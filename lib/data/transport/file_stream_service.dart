import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'package:convert/convert.dart';
import 'package:crypto/crypto.dart' as crypto;
import 'package:fixnum/fixnum.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:lanchat/core/constants/app_constants.dart';
import 'package:lanchat/core/errors/failures.dart';
import 'package:lanchat/core/utils/lamport_clock.dart';
import 'package:lanchat/core/utils/logger.dart';
import 'package:lanchat/core/utils/ulid.dart';
import 'package:lanchat/data/protocol/lanchat_pb.dart';
import 'package:lanchat/data/repositories/chat_repository_impl.dart';
import 'package:lanchat/data/transport/mesh_transport.dart';
import 'package:lanchat/domain/entities/file_transfer.dart';

/// Streaming 256 KiB chunked file transfer engine (zero full-file buffering,
/// safe for 100 MB+ files on mobile devices).
final class FileStreamService {
  FileStreamService({
    required MeshTransport transport,
    required RoomPayloadCipher cipher,
    required String localPeerId,
    LamportClock? clock,
  })  : _transport = transport,
        _cipher = cipher,
        _localPeerId = localPeerId,
        _clock = clock ?? LamportClock() {
    _inboundSub = _transport.inboundFrames.listen(_handleInboundFrame);
  }

  final MeshTransport _transport;
  final RoomPayloadCipher _cipher;
  final String _localPeerId;
  final LamportClock _clock;

  StreamSubscription<LanFrame>? _inboundSub;
  final Map<String, FileTransfer> _transfers = {};
  final Set<String> _cancelledIds = {};
  final Map<String, _InboundFileState> _inboundStates = {};
  final StreamController<Map<String, FileTransfer>> _controller =
      StreamController<Map<String, FileTransfer>>.broadcast();

  Stream<Map<String, FileTransfer>> get transfersStream => _controller.stream;

  /// Computes SHA-256 of [file] in 256 KiB streaming slices (no OOM).
  Future<Uint8List> computeFileSha256(File file) async {
    final output = AccumulatorSink<crypto.Digest>();
    final input = crypto.sha256.startChunkedConversion(output);
    final raf = await file.open();
    try {
      while (true) {
        final chunk = await raf.read(AppConstants.fileChunkSize);
        if (chunk.isEmpty) break;
        input.add(chunk);
      }
    } finally {
      await raf.close();
    }
    input.close();
    return Uint8List.fromList(output.events.single.bytes);
  }

  Future<FileTransfer> sendFile({
    required String roomId,
    required String filePath,
    required String fileName,
    required String mimeType,
    Uint8List? thumbnailBytes,
    String? targetPeerId,
    int startFromChunk = 0,
  }) async {
    final file = File(filePath);
    if (!await file.exists()) {
      throw const ValidationFailure('Selected file does not exist');
    }
    final totalBytes = await file.length();
    if (totalBytes <= 0 || totalBytes > AppConstants.maxFileBytes) {
      throw const ValidationFailure('File size exceeds 100 MiB limit');
    }

    final fileId = UlidGenerator.next();
    const chunkSize = AppConstants.fileChunkSize;
    final totalChunks = (totalBytes / chunkSize).ceil();
    final digest = await computeFileSha256(file);

    final transfer = FileTransfer(
      fileId: fileId,
      roomId: roomId,
      senderId: _localPeerId,
      fileName: fileName,
      mimeType: mimeType,
      totalBytes: totalBytes,
      chunkSize: chunkSize,
      totalChunks: totalChunks,
      completedChunks: startFromChunk,
      sha256Digest: digest,
      status: FileTransferStatus.inProgress,
      createdAt: DateTime.now(),
      localPath: filePath,
      thumbnailBytes: thumbnailBytes,
    );
    _transfers[fileId] = transfer;
    _emit();

    // 1. Send FILE_OFFER
    final offer = FileOfferPayload()
      ..fileId = fileId
      ..roomId = roomId
      ..fileName = fileName
      ..mimeType = mimeType
      ..totalBytes = Int64(totalBytes)
      ..chunkSize = chunkSize
      ..totalChunks = totalChunks
      ..sha256Digest = digest;
    if (thumbnailBytes != null &&
        thumbnailBytes.length <= AppConstants.maxThumbnailBytes) {
      offer.thumbnailBytes = thumbnailBytes;
    }

    final offerFrame = LanFrame()
      ..protocolVersion = AppConstants.protocolVersion
      ..type = FrameType.fileOffer
      ..senderId = _localPeerId
      ..lamportClock = Int64(_clock.tick())
      ..payload = offer.writeToBuffer();
    offerFrame.signature = await _cipher.signFrameDigest(offerFrame);
    _transport.sendFrame(offerFrame, targetPeerId: targetPeerId);

    // 2. Stream encrypted 256 KiB chunks
    unawaited(
      _streamChunks(
        file: file,
        transfer: transfer,
        startFromChunk: startFromChunk,
        targetPeerId: targetPeerId,
      ),
    );

    return transfer;
  }

  Future<void> _streamChunks({
    required File file,
    required FileTransfer transfer,
    required int startFromChunk,
    String? targetPeerId,
  }) async {
    final raf = await file.open();
    try {
      await raf.setPosition(startFromChunk * transfer.chunkSize);
      for (var idx = startFromChunk; idx < transfer.totalChunks; idx++) {
        if (_cancelledIds.contains(transfer.fileId)) {
          _transfers[transfer.fileId] = transfer.copyWith(
            status: FileTransferStatus.cancelled,
          );
          _emit();
          return;
        }

        final plainChunk = await raf.read(transfer.chunkSize);
        if (plainChunk.isEmpty) break;

        final enc = await _cipher.encrypt(
          roomId: transfer.roomId,
          messageId: '${transfer.fileId}:$idx',
          plaintext: plainChunk,
        );

        final chunkPayload = FileChunkPayload()
          ..fileId = transfer.fileId
          ..chunkIndex = idx
          ..nonce = enc.nonce
          ..ciphertext = enc.ciphertext;

        final frame = LanFrame()
          ..protocolVersion = AppConstants.protocolVersion
          ..type = FrameType.fileChunk
          ..senderId = _localPeerId
          ..lamportClock = Int64(_clock.tick())
          ..payload = chunkPayload.writeToBuffer();
        frame.signature = await _cipher.signFrameDigest(frame);
        _transport.sendFrame(frame, targetPeerId: targetPeerId);

        _transfers[transfer.fileId] = _transfers[transfer.fileId]!.copyWith(
          completedChunks: idx + 1,
        );
        _emit();

        // Yield briefly to keep UI 60fps and avoid saturating WebSocket buffers
        if (idx % 4 == 0) {
          await Future<void>.delayed(const Duration(milliseconds: 2));
        }
      }

      _transfers[transfer.fileId] = _transfers[transfer.fileId]!.copyWith(
        status: FileTransferStatus.completed,
      );
      _emit();
    } catch (e) {
      AppLogger.error('Files', 'Chunk stream failed', e);
      _transfers[transfer.fileId] = _transfers[transfer.fileId]!.copyWith(
        status: FileTransferStatus.failed,
        errorMessage: e.toString(),
      );
      _emit();
    } finally {
      await raf.close();
    }
  }

  Future<void> cancelTransfer(String fileId) async {
    _cancelledIds.add(fileId);
    final existing = _transfers[fileId];
    if (existing != null) {
      _transfers[fileId] = existing.copyWith(
        status: FileTransferStatus.cancelled,
      );
      _emit();
    }
  }

  Future<void> _handleInboundFrame(LanFrame frame) async {
    switch (frame.type) {
      case FrameType.fileOffer:
        await _onFileOffer(frame.senderId, FileOfferPayload.fromBuffer(frame.payload));
        break;
      case FrameType.fileChunk:
        await _onFileChunk(frame.senderId, FileChunkPayload.fromBuffer(frame.payload));
        break;
      case FrameType.fileAck:
        final ack = FileAckPayload.fromBuffer(frame.payload);
        if (ack.rejected) {
          await cancelTransfer(ack.fileId);
        } else if (ack.completed && _transfers.containsKey(ack.fileId)) {
          _transfers[ack.fileId] = _transfers[ack.fileId]!.copyWith(
            status: FileTransferStatus.completed,
          );
          _emit();
        }
        break;
      default:
        break;
    }
  }

  Future<void> _onFileOffer(String senderId, FileOfferPayload offer) async {
    if (offer.totalBytes.toInt() > AppConstants.maxFileBytes) return;
    final dir = await getApplicationDocumentsDirectory();
    final safeName = p.basename(offer.fileName);
    final destFile = File(p.join(dir.path, 'lanchat_files', '${offer.fileId}_$safeName'));
    await destFile.parent.create(recursive: true);

    // ignore: close_sinks
    final sink = destFile.openWrite(mode: FileMode.writeOnly);
    _inboundStates[offer.fileId] = _InboundFileState(
      roomId: offer.roomId,
      senderId: senderId,
      destFile: destFile,
      sink: sink,
      expectedSha256: Uint8List.fromList(offer.sha256Digest),
      totalChunks: offer.totalChunks,
    );

    _transfers[offer.fileId] = FileTransfer(
      fileId: offer.fileId,
      roomId: offer.roomId,
      senderId: senderId,
      fileName: safeName,
      mimeType: offer.mimeType,
      totalBytes: offer.totalBytes.toInt(),
      chunkSize: offer.chunkSize,
      totalChunks: offer.totalChunks,
      completedChunks: 0,
      sha256Digest: Uint8List.fromList(offer.sha256Digest),
      status: FileTransferStatus.inProgress,
      createdAt: DateTime.now(),
      localPath: destFile.path,
      thumbnailBytes: offer.thumbnailBytes.isEmpty
          ? null
          : Uint8List.fromList(offer.thumbnailBytes),
    );
    _emit();
  }

  Future<void> _onFileChunk(String senderId, FileChunkPayload chunk) async {
    final state = _inboundStates[chunk.fileId];
    final transfer = _transfers[chunk.fileId];
    if (state == null || transfer == null || _cancelledIds.contains(chunk.fileId)) {
      return;
    }

    try {
      final plain = await _cipher.decrypt(
        roomId: state.roomId,
        senderId: senderId,
        messageId: '${chunk.fileId}:${chunk.chunkIndex}',
        nonce: Uint8List.fromList(chunk.nonce),
        ciphertext: Uint8List.fromList(chunk.ciphertext),
      );
      state.sink.add(plain);
      final received = chunk.chunkIndex + 1;
      _transfers[chunk.fileId] = transfer.copyWith(completedChunks: received);
      _emit();

      if (received >= state.totalChunks) {
        await state.sink.flush();
        await state.sink.close();
        final actualSha = await computeFileSha256(state.destFile);
        final verified = _bytesEqual(actualSha, state.expectedSha256);

        _transfers[chunk.fileId] = _transfers[chunk.fileId]!.copyWith(
          status: verified
              ? FileTransferStatus.completed
              : FileTransferStatus.failed,
          errorMessage: verified ? null : 'SHA-256 verification failed',
        );
        _emit();

        final ack = FileAckPayload()
          ..fileId = chunk.fileId
          ..nextChunkIndex = received
          ..completed = verified
          ..rejected = !verified;
        final ackFrame = LanFrame()
          ..protocolVersion = AppConstants.protocolVersion
          ..type = FrameType.fileAck
          ..senderId = _localPeerId
          ..lamportClock = Int64(_clock.tick())
          ..payload = ack.writeToBuffer();
        ackFrame.signature = await _cipher.signFrameDigest(ackFrame);
        _transport.sendFrame(ackFrame, targetPeerId: senderId);
        _inboundStates.remove(chunk.fileId);
      }
    } catch (e) {
      AppLogger.warn('Files', 'Failed to process chunk ${chunk.chunkIndex}', e);
    }
  }

  bool _bytesEqual(Uint8List a, Uint8List b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a[i] ^ b[i];
    }
    return diff == 0;
  }

  void _emit() {
    if (!_controller.isClosed) {
      _controller.add(Map.unmodifiable(_transfers));
    }
  }

  Future<void> dispose() async {
    await _inboundSub?.cancel();
    for (final s in _inboundStates.values) {
      await s.sink.close();
    }
    _inboundStates.clear();
    await _controller.close();
  }
}

final class _InboundFileState {
  _InboundFileState({
    required this.roomId,
    required this.senderId,
    required this.destFile,
    required this.sink,
    required this.expectedSha256,
    required this.totalChunks,
  });

  final String roomId;
  final String senderId;
  final File destFile;
  final IOSink sink;
  final Uint8List expectedSha256;
  final int totalChunks;
}

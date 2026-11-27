import 'dart:typed_data';
import 'package:lanchat/data/transport/file_stream_service.dart';
import 'package:lanchat/domain/entities/file_transfer.dart';
import 'package:lanchat/domain/repositories/file_repository.dart';

final class FileRepositoryImpl implements FileRepository {
  FileRepositoryImpl(this._service);

  final FileStreamService _service;

  @override
  Stream<Map<String, FileTransfer>> watchTransfers() => _service.transfersStream;

  @override
  Future<FileTransfer> sendFile({
    required String roomId,
    required String filePath,
    required String fileName,
    required String mimeType,
    Uint8List? thumbnailBytes,
    String? targetPeerId,
  }) =>
      _service.sendFile(
        roomId: roomId,
        filePath: filePath,
        fileName: fileName,
        mimeType: mimeType,
        thumbnailBytes: thumbnailBytes,
        targetPeerId: targetPeerId,
      );

  @override
  Future<void> cancelTransfer(String fileId) => _service.cancelTransfer(fileId);

  @override
  Future<void> dispose() => _service.dispose();
}

import 'dart:convert';
import 'dart:typed_data';
import 'package:lanchat/core/constants/app_constants.dart';
import 'package:lanchat/core/errors/failures.dart';
import 'package:lanchat/data/protocol/lanchat_pb.dart';

/// Encodes and validates 4-byte length-prefixed Protobuf frames.
///
/// Enforces protocol version checks, frame size limits, and required fields
/// before passing frames to the transport or crypto layers.
final class FrameCodec {
  const FrameCodec();

  /// Encodes [frame] into `[uint32_be length][protobuf bytes]`.
  Uint8List encode(LanFrame frame) {
    _validateFrame(frame);
    final body = frame.writeToBuffer();
    if (body.length > AppConstants.maxFrameBytes) {
      throw ProtocolFailure(
        'Encoded frame exceeds max size (${body.length} > ${AppConstants.maxFrameBytes})',
      );
    }

    final out = Uint8List(4 + body.length);
    final header = ByteData.sublistView(out, 0, 4);
    header.setUint32(0, body.length, Endian.big);
    out.setRange(4, out.length, body);
    return out;
  }

  /// Decodes a single length-prefixed frame from [rawBytes].
  LanFrame decode(Uint8List rawBytes) {
    if (rawBytes.length < 4) {
      throw const ProtocolFailure('Truncated frame header (< 4 bytes)');
    }
    final length = ByteData.sublistView(rawBytes, 0, 4).getUint32(0, Endian.big);
    if (length == 0 || length > AppConstants.maxFrameBytes) {
      throw ProtocolFailure('Invalid frame length: $length');
    }
    if (rawBytes.length != 4 + length) {
      throw ProtocolFailure(
        'Frame length mismatch: expected ${4 + length}, got ${rawBytes.length}',
      );
    }

    final LanFrame frame;
    try {
      frame = LanFrame.fromBuffer(rawBytes.sublist(4));
    } catch (e) {
      throw ProtocolFailure('Malformed protobuf payload', e);
    }

    _validateFrame(frame);
    return frame;
  }

  /// Canonical byte sequence covered by `LanFrame.signature`.
  Uint8List signatureDigestInput(LanFrame frame) {
    final senderBytes = utf8.encode(frame.senderId);
    final out = BytesBuilder(copy: false);
    final header = ByteData(16);
    header.setUint32(0, frame.protocolVersion, Endian.big);
    header.setUint32(4, frame.type.value, Endian.big);
    header.setUint64(8, frame.lamportClock.toInt(), Endian.big);
    out.add(header.buffer.asUint8List());
    out.add(senderBytes);
    out.add(frame.payload);
    return out.toBytes();
  }

  void _validateFrame(LanFrame frame) {
    if (frame.protocolVersion != AppConstants.protocolVersion) {
      throw ProtocolFailure(
        'Unsupported protocol version: ${frame.protocolVersion}',
      );
    }
    if (frame.type == FrameType.unspecified) {
      throw const ProtocolFailure('Unspecified frame type');
    }
    if (frame.senderId.isEmpty || frame.senderId.length > 64) {
      throw const ProtocolFailure('Invalid senderId');
    }
    if (frame.payload.length > AppConstants.maxFrameBytes) {
      throw const ProtocolFailure('Payload exceeds maximum frame size');
    }
  }
}

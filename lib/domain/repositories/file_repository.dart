import 'dart:typed_data';
import 'package:lanchat/domain/entities/file_transfer.dart';

/// Abstract contract for streaming, resumable, SHA-256 verified file transfers.
abstract interface class FileRepository {
  Stream<Map<String, FileTransfer>> watchTransfers();
  Future<FileTransfer> sendFile({
    required String roomId,
    required String filePath,
    required String fileName,
    required String mimeType,
    Uint8List? thumbnailBytes,
    String? targetPeerId,
  });
  Future<void> cancelTransfer(String fileId);
  Future<void> dispose();
}

import 'dart:typed_data';

enum FileTransferStatus {
  pending,
  inProgress,
  completed,
  failed,
  cancelled,
}

/// Immutable state of a chunked, SHA-256 verified file/image/voice transfer.
final class FileTransfer {
  const FileTransfer({
    required this.fileId,
    required this.roomId,
    required this.senderId,
    required this.fileName,
    required this.mimeType,
    required this.totalBytes,
    required this.chunkSize,
    required this.totalChunks,
    required this.completedChunks,
    required this.sha256Digest,
    required this.status,
    required this.createdAt,
    this.localPath,
    this.thumbnailBytes,
    this.errorMessage,
  });

  final String fileId;
  final String roomId;
  final String senderId;
  final String fileName;
  final String mimeType;
  final int totalBytes;
  final int chunkSize;
  final int totalChunks;
  final int completedChunks;
  final Uint8List sha256Digest;
  final FileTransferStatus status;
  final DateTime createdAt;
  final String? localPath;
  final Uint8List? thumbnailBytes;
  final String? errorMessage;

  double get progress =>
      totalChunks == 0 ? 0.0 : (completedChunks / totalChunks).clamp(0.0, 1.0);

  FileTransfer copyWith({
    int? completedChunks,
    FileTransferStatus? status,
    String? localPath,
    String? errorMessage,
  }) {
    return FileTransfer(
      fileId: fileId,
      roomId: roomId,
      senderId: senderId,
      fileName: fileName,
      mimeType: mimeType,
      totalBytes: totalBytes,
      chunkSize: chunkSize,
      totalChunks: totalChunks,
      completedChunks: completedChunks ?? this.completedChunks,
      sha256Digest: sha256Digest,
      status: status ?? this.status,
      createdAt: createdAt,
      localPath: localPath ?? this.localPath,
      thumbnailBytes: thumbnailBytes,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

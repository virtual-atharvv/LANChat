import 'package:lanchat/core/constants/app_constants.dart';
import 'package:lanchat/core/errors/failures.dart';
import 'package:lanchat/domain/entities/message.dart';
import 'package:lanchat/domain/repositories/chat_repository.dart';

/// Validates and dispatches an outgoing message through [ChatRepository].
final class SendMessageUseCase {
  const SendMessageUseCase(this._repository);

  final ChatRepository _repository;

  Future<ChatMessage> call({
    required String roomId,
    required String text,
    String? replyToMessageId,
  }) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) {
      throw const ValidationFailure('Message cannot be empty');
    }
    if (trimmed.length > AppConstants.maxMessageBytes) {
      throw const ValidationFailure('Message exceeds maximum allowed length');
    }
    return _repository.sendTextMessage(
      roomId: roomId,
      text: trimmed,
      replyToMessageId: replyToMessageId,
    );
  }
}

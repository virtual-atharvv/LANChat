import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lanchat/domain/entities/message.dart';

/// Accessible chat bubble with swipe-to-reply, reactions, delivery ticks,
/// and pinned/edited badges.
class MessageBubble extends StatelessWidget {
  const MessageBubble({
    super.key,
    required this.message,
    required this.isMine,
    required this.onReply,
    required this.onReact,
    required this.onLongPress,
  });

  final ChatMessage message;
  final bool isMine;
  final VoidCallback onReply;
  final ValueChanged<String> onReact;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bubbleColor =
        isMine ? scheme.primaryContainer : scheme.surfaceContainerHigh;

    return Dismissible(
      key: ValueKey('swipe_${message.messageId}'),
      direction: DismissDirection.startToEnd,
      confirmDismiss: (_) async {
        await HapticFeedback.lightImpact();
        onReply();
        return false;
      },
      background: const Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: EdgeInsets.only(left: 16),
          child: Icon(Icons.reply_rounded),
        ),
      ),
      child: Align(
        alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
        child: GestureDetector(
          onLongPress: () {
            HapticFeedback.mediumImpact();
            onLongPress();
          },
          child: Semantics(
            label: '${message.senderName}: ${message.body}',
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(context).width * 0.78,
              ),
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: bubbleColor,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isMine)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        message.senderName,
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                  if (message.isPinned)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.push_pin_rounded,
                              size: 13, color: scheme.tertiary),
                          const SizedBox(width: 4),
                          Text('Pinned',
                              style: Theme.of(context).textTheme.labelSmall),
                        ],
                      ),
                    ),
                  Text(
                    message.body,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontStyle: message.isDeleted
                              ? FontStyle.italic
                              : FontStyle.normal,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (message.editedAt != null)
                        Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: Text(
                            'edited',
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ),
                      Text(
                        _formatTime(message.sentAt),
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      if (isMine) ...[
                        const SizedBox(width: 4),
                        _DeliveryIcon(state: message.deliveryState),
                      ],
                    ],
                  ),
                  if (message.reactions.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      children: message.reactions.entries.map((e) {
                        return InkWell(
                          onTap: () => onReact(e.key),
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text('${e.key} ${e.value.length}'),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}

class _DeliveryIcon extends StatelessWidget {
  const _DeliveryIcon({required this.state});
  final DeliveryState state;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return switch (state) {
      DeliveryState.queued => const Icon(Icons.schedule_rounded, size: 14),
      DeliveryState.sent => const Icon(Icons.check_rounded, size: 14),
      DeliveryState.delivered => const Icon(Icons.done_all_rounded, size: 14),
      DeliveryState.read =>
        Icon(Icons.done_all_rounded, size: 14, color: scheme.primary),
    };
  }
}

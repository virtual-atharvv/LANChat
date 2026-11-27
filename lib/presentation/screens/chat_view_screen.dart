import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanchat/domain/entities/message.dart';
import 'package:lanchat/presentation/providers/app_providers.dart';
import 'package:lanchat/presentation/widgets/message_bubble.dart';
import 'package:mime/mime.dart';

class ChatViewScreen extends ConsumerStatefulWidget {
  const ChatViewScreen({
    super.key,
    required this.roomId,
    required this.roomName,
  });

  final String roomId;
  final String roomName;

  @override
  ConsumerState<ChatViewScreen> createState() => _ChatViewScreenState();
}

class _ChatViewScreenState extends ConsumerState<ChatViewScreen> {
  final _textController = TextEditingController();
  ChatMessage? _replyTarget;

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final boot = ref.read(bootstrapProvider).valueOrNull;
      await boot?.chatRepository.markRoomRead(widget.roomId);
      await boot?.chatRepository.requestRoomSync(widget.roomId);
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  Future<void> _sendText() async {
    final text = _textController.text.trim();
    if (text.isEmpty) return;
    final boot = ref.read(bootstrapProvider).valueOrNull;
    if (boot == null) return;

    _textController.clear();
    final replyId = _replyTarget?.messageId;
    setState(() => _replyTarget = null);

    await boot.chatRepository.sendTextMessage(
      roomId: widget.roomId,
      text: text,
      replyToMessageId: replyId,
    );
  }

  Future<void> _pickAndSendFile() async {
    final result = await FilePicker.platform.pickFiles();
    final path = result?.files.single.path;
    final name = result?.files.single.name;
    if (path == null || name == null) return;

    final boot = ref.read(bootstrapProvider).valueOrNull;
    if (boot == null) return;
    await boot.fileRepository.sendFile(
      roomId: widget.roomId,
      filePath: path,
      fileName: name,
      mimeType: lookupMimeType(path) ?? 'application/octet-stream',
    );
  }

  Future<void> _showMessageActions(ChatMessage msg, bool isMine) async {
    final boot = ref.read(bootstrapProvider).valueOrNull;
    if (boot == null) return;
    await showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: ['👍', '❤️', '😂', '🔥', '👀'].map((e) {
                  return IconButton(
                    onPressed: () {
                      Navigator.pop(ctx);
                      boot.chatRepository.sendReaction(
                        roomId: widget.roomId,
                        targetMessageId: msg.messageId,
                        emoji: e,
                      );
                    },
                    icon: Text(e, style: const TextStyle(fontSize: 24)),
                  );
                }).toList(),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.push_pin_outlined),
              title: Text(msg.isPinned ? 'Unpin message' : 'Pin message'),
              onTap: () {
                Navigator.pop(ctx);
                boot.chatRepository.togglePinMessage(
                  roomId: widget.roomId,
                  targetMessageId: msg.messageId,
                  pinned: !msg.isPinned,
                );
              },
            ),
            if (isMine && !msg.isDeleted)
              ListTile(
                leading: const Icon(Icons.delete_outline_rounded),
                title: const Text('Delete for everyone'),
                onTap: () {
                  Navigator.pop(ctx);
                  boot.chatRepository.deleteMessage(
                    roomId: widget.roomId,
                    targetMessageId: msg.messageId,
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final messagesAsync = ref.watch(roomMessagesProvider(widget.roomId));
    final transfers = ref.watch(fileTransfersProvider).valueOrNull ?? const {};
    final localPeerId =
        ref.watch(bootstrapProvider).valueOrNull?.identity.peerId ?? '';

    final roomTransfers =
        transfers.values.where((t) => t.roomId == widget.roomId).toList();

    return Scaffold(
      appBar: AppBar(title: Text(widget.roomName)),
      body: Column(
        children: [
          if (roomTransfers.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: Theme.of(context).colorScheme.surfaceContainerHigh,
              child: Column(
                children: roomTransfers.map((t) {
                  return Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(t.fileName,
                                overflow: TextOverflow.ellipsis),
                            LinearProgressIndicator(value: t.progress),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () => ref
                            .read(bootstrapProvider)
                            .valueOrNull
                            ?.fileRepository
                            .cancelTransfer(t.fileId),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          Expanded(
            child: messagesAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
              data: (messages) => ListView.builder(
                itemCount: messages.length,
                itemBuilder: (_, i) {
                  final msg = messages[i];
                  final isMine = msg.senderId == localPeerId;
                  return MessageBubble(
                    message: msg,
                    isMine: isMine,
                    onReply: () => setState(() => _replyTarget = msg),
                    onReact: (emoji) => ref
                        .read(bootstrapProvider)
                        .valueOrNull
                        ?.chatRepository
                        .sendReaction(
                          roomId: widget.roomId,
                          targetMessageId: msg.messageId,
                          emoji: emoji,
                        ),
                    onLongPress: () => _showMessageActions(msg, isMine),
                  );
                },
              ),
            ),
          ),
          if (_replyTarget != null)
            ListTile(
              dense: true,
              title: Text('Replying to ${_replyTarget!.senderName}'),
              subtitle: Text(_replyTarget!.body, maxLines: 1),
              trailing: IconButton(
                icon: const Icon(Icons.close_rounded),
                onPressed: () => setState(() => _replyTarget = null),
              ),
            ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  IconButton(
                    tooltip: 'Attach file',
                    icon: const Icon(Icons.attach_file_rounded),
                    onPressed: _pickAndSendFile,
                  ),
                  Expanded(
                    child: TextField(
                      controller: _textController,
                      onSubmitted: (_) => _sendText(),
                      decoration: const InputDecoration(
                        hintText: 'Encrypted message...',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    tooltip: 'Send',
                    icon: const Icon(Icons.send_rounded),
                    onPressed: _sendText,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

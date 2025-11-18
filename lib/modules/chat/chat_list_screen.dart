import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:collection/collection.dart';
import 'package:flutter/services.dart';
import 'package:medcub/modules/service/chat_db_helper.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'group_chat_bloc.dart';

class ChannelListScreen extends StatefulWidget {
  final StreamChatClient client;
  const ChannelListScreen({super.key, required this.client});

  @override
  State<ChannelListScreen> createState() => _ChannelListScreenState();
}

class _ChannelListScreenState extends State<ChannelListScreen> {
  late GroupChatBloc bloc;
  late Stream<List<Channel>> _channelsStream;

  final Map<String, bool> _expanded = {
    'direct': true,
    'group': true,
    'role': true,
  };

  @override
  void initState() {
    super.initState();
    bloc = GroupChatBloc(widget.client);
    _setupStream();
  }

  void _setupStream() {
    final me = widget.client.state.currentUser!.id;
    _channelsStream = widget.client
        .queryChannels(
          filter: Filter.in_('members', [me]),
          state: true,
          watch: true,
          presence: true,
        )
        .asyncMap((channels) async {
          for (final c in channels) {
            try {
              await c.query(state: true, watch: true, presence: true);
            } catch (_) {}
          }
          channels.sort((a, b) {
            final aTime = a.lastMessageAt ?? a.createdAt ?? DateTime(0);
            final bTime = b.lastMessageAt ?? b.createdAt ?? DateTime(0);
            return bTime.compareTo(aTime);
          });
          return channels;
        });
  }

  @override
  Widget build(BuildContext context) {
    final currentUserId = widget.client.state.currentUser!.id;
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(
                widget.client.state.currentUser?.image ??
                    'https://getstream.io/random_png/?id=$currentUserId',
              ),
              radius: 18,
            ),
            const SizedBox(width: 10),
            const Text(
              'Chats',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),
      body: StreamBuilder<List<Channel>>(
        stream: _channelsStream,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final channels = snapshot.data!;
          if (channels.isEmpty) {
            return const Center(
              child: Text('No chats yet', style: TextStyle(color: Colors.grey)),
            );
          }

          final directChats = channels
              .where((c) =>
                  c.extraData['isGroup'] != true &&
                  !(c.extraData.containsKey('allowed_roles')))
              .toList();
          final groupChats = channels
              .where((c) =>
                  c.extraData['isGroup'] == true &&
                  !(c.extraData.containsKey('allowed_roles')))
              .toList();
          final roleBasedGroups = channels
              .where((c) => c.extraData['allowed_roles'] != null)
              .toList();

          return ListView(
            padding: const EdgeInsets.symmetric(vertical: 8),
            children: [
              _buildSection('Direct Chats', 'direct', directChats, currentUserId),
              _buildSection('Group Chats', 'group', groupChats, currentUserId),
              _buildSection('Role-Based Groups', 'role', roleBasedGroups, currentUserId),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSection(
    String title,
    String key,
    List<Channel> channels,
    String currentUserId,
  ) {
    if (channels.isEmpty) return const SizedBox.shrink();
    final expanded = _expanded[key] ?? true;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Card(
        color: Colors.white,
        elevation: 2,
        shadowColor: Colors.grey.shade200,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: ExpansionTile(
          initiallyExpanded: expanded,
          collapsedBackgroundColor: Colors.white,
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          childrenPadding: const EdgeInsets.only(bottom: 6),
          iconColor: Colors.blueAccent,
          onExpansionChanged: (value) => setState(() => _expanded[key] = value),
          title: Text(
            '$title (${channels.length})',
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 15,
              color: Colors.black87,
            ),
          ),
          children: channels.map((channel) {
            final members = channel.state?.members ?? [];
            final otherUser =
                members.firstWhereOrNull((m) => m.userId != currentUserId)?.user;
            final isGroup = channel.extraData['isGroup'] == true;
            final displayName = isGroup
                ? (channel.extraData['name'] ?? 'Group Chat').toString()
                : (otherUser?.name ?? 'Chat');
            final avatarUrl =
                (channel.extraData['image'] ?? otherUser?.image ??
                        'https://getstream.io/random_png/?id=${channel.id}')
                    .toString();

            final lastMessage = (channel.state?.messages.isNotEmpty ?? false)
                ? channel.state!.messages.last
                : null;

            final timeText = lastMessage?.createdAt != null
                ? _formatTime(lastMessage!.createdAt)
                : '';

            return ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              leading: CircleAvatar(
                radius: 26,
                backgroundImage: NetworkImage(avatarUrl),
              ),
              title: Text(
                displayName,
                style: const TextStyle(
                    fontWeight: FontWeight.w600, color: Colors.black87),
              ),
              subtitle: Row(
                children: [
                  Expanded(
                    child: Text(
                      lastMessage?.text ?? 'No messages yet',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ),
                  if (timeText.isNotEmpty)
                    Text(
                      ' • $timeText',
                      style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 11,
                          fontWeight: FontWeight.w500),
                    ),
                ],
              ),
              onTap: () async {
                await channel.watch();
                await channel.query(
                  state: true,
                  watch: true,
                  presence: true,
                  messagesPagination: const PaginationParams(limit: 30),
                );
                if (!mounted) return;
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChatScreen(channel: channel),
                  ),
                );
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);
    if (difference.inDays == 0) {
      return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      return days[time.weekday - 1];
    } else {
      return '${time.day}/${time.month}/${time.year}';
    }
  }
}

class ChatScreen extends StatefulWidget {
  final Channel channel;
  const ChatScreen({super.key, required this.channel});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late Channel channel;

  @override
  void initState() {
    super.initState();
    channel = widget.channel;
     // ✅ Listen to Stream’s internal delete event (from long-press “Delete”)
 


    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await channel.query(
        state: true,
        watch: true,
        presence: true,
        messagesPagination: const PaginationParams(limit: 50),
      );

      await _loadLocalMessages();
      _listenForNewMessages();

      setState(() {});
    });
  }

  Future<void> _loadLocalMessages() async {
    final localMessages = await ChatDBHelper.getMessages(channel.cid!);
    if (localMessages.isEmpty) return;

    for (final m in localMessages) {
      if (m['isSynced'] != 1) continue;

      final msgId = m['messageId'] as String?;
      final text = m['text'] as String? ?? '';
      final attachmentsJson = m['attachments'];
      List<Attachment> attachments = [];

      if (attachmentsJson != null && attachmentsJson.toString().isNotEmpty) {
        try {
          final decoded = jsonDecode(attachmentsJson) as List;
          attachments = decoded
              .map((a) => Attachment.fromJson(a as Map<String, dynamic>))
              .toList();
        } catch (e) {
          debugPrint('⚠️ Attachment decode failed: $e');
        }
      }

      final alreadyInChannel =
          channel.state?.messages.any((cm) => cm.id == msgId) ?? false;
      if (alreadyInChannel) continue;

      final msg = Message(
        id: msgId,
        text: text,
        attachments: attachments,
        user: channel.client.state.currentUser,
        createdAt: DateTime.tryParse(m['createdAt'] ?? '') ?? DateTime.now(),
      );

      channel.state?.updateMessage(msg);
    }
  }

  void _listenForNewMessages() {
    channel.state?.messagesStream.listen((messages) async {
      for (final msg in messages) {
        if ((msg.text ?? '').isEmpty && msg.attachments.isEmpty) continue;

        final attachmentsJson =
            jsonEncode(msg.attachments.map((a) => a.toJson()).toList());

        await ChatDBHelper.insertMessage({
          'messageId': msg.id,
          'channelCid': channel.cid,
          'userId': msg.user?.id ?? '',
          'text': msg.text ?? '',
          'attachments': attachmentsJson,
          'createdAt': msg.createdAt.toIso8601String(),
          'isSynced': 1,
        });
      }
    });
  }

  Future<void> _onMessageSent(Message message) async {
    final attachmentsJson =
        jsonEncode(message.attachments.map((a) => a.toJson()).toList());

    await ChatDBHelper.insertMessage({
      'messageId': message.id,
      'channelCid': channel.cid,
      'userId': message.user?.id ?? '',
      'text': message.text ?? '',
      'attachments': attachmentsJson,
      'createdAt': message.createdAt.toIso8601String(),
      'isSynced': 1,
    });
  }

  /// ✅ final-safe delete: try → if API says "pending", just show snack
Future<void> safeDeleteMessage(Channel channel, Message message) async {
  try {
    final isPending = message.state == null ||
        message.state!.isSending == true ||
        message.state!.isFailed == true ||
        message.id.startsWith('local-') ||
        message.id.isEmpty;

    if (isPending) {
      debugPrint('⚠️ Pending message → delete locally only');
      await ChatDBHelper.deleteMessage(message.id);
      channel.state?.removeMessage(message);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('⚠️ Pending message deleted locally'),
            backgroundColor: Colors.orange,
          ),
        );
      }
      return;
    }

    // ✅ Hard delete for server messages
    await channel.deleteMessage(message, hard: true);
    await ChatDBHelper.deleteMessage(message.id);
    channel.state?.removeMessage(message);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✅ Message deleted permanently'),
          backgroundColor: Colors.green,
        ),
      );
    }
  } catch (e) {
    debugPrint('❌ Delete failed: $e');
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Delete failed: $e')),
      );
    }
  }
}





  @override
  Widget build(BuildContext context) {
    return StreamChannel(
      channel: channel,
      child: Scaffold(
        appBar: const StreamChannelHeader(),
        body: Column(
          children: [
            Expanded(
  child: StreamMessageListView(
    showFloatingDateDivider: true,
    showConnectionStateTile: true,
    onMessageTap: (message) {
      if (message.isDeleted == true) return;

      showModalBottomSheet(
        context: context,
        builder: (_) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.edit),
                title: const Text('Edit Message'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.copy),
                title: const Text('Copy Message'),
                onTap: () {
                  Navigator.pop(context);
                  Clipboard.setData(ClipboardData(text: message.text ?? ''));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Copied to clipboard')),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.push_pin),
                title: const Text('Pin to Conversation'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: const Text('Delete Message'),
                onTap: () async {
                  Navigator.pop(context);
                  await safeDeleteMessage(channel, message);
                },
              ),
            ],
          ),
        ),
      );
    },
  ),
),

            StreamMessageInput(
              onMessageSent: (message) async {
                await _onMessageSent(message);
              },
            ),
          ],
        ),
      ),
    );
  }
}

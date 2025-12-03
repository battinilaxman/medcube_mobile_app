import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:medcub/core/theme.dart';
import 'package:medcub/l10n/app_localizations.dart';

class ChannelListScreen extends StatefulWidget {
  final StreamChatClient client;

  const ChannelListScreen({super.key, required this.client});

  @override
  State<ChannelListScreen> createState() => _ChannelListScreenState();
}

class _ChannelListScreenState extends State<ChannelListScreen> {
  late Channel alarmCenterChannel;
  late Channel care4youChannel;

  @override
  void initState() {
    super.initState();
    final me = widget.client.state.currentUser!.id;

    // 🔥 USER "cool-shadow-7" is the ONLY member
    alarmCenterChannel = widget.client.channel(
      'messaging',
      id: 'alarm_center_chat',
      extraData: {
        "name": "Alarm Center",
        "members": [me],
      },
    );

    care4youChannel = widget.client.channel(
      'messaging',
      id: 'care4you_chat',
      extraData: {
        "name": "Care4You",
        "members": [me],
      },
    );

    // 🔥 Create or watch both channels
    alarmCenterChannel.watch();
    care4youChannel.watch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _header(context),

            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xffE9E9E9)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 16),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        "Contacts:",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(height: 12),

                    Expanded(
                      child: ListView(
                        children: [
                          _contactTile("Alarm Center", alarmCenterChannel),
                          Divider(height: 1, color: Color(0xffeeeeee)),
                          _contactTile("Care4You", care4youChannel),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xffeeeeee))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            t.chatTitle,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          GestureDetector(
            onTap: () {},
            child: Row(
              children: [
                Text("Close", style: ThemeConfig.primary12large),
                SizedBox(width: 4),
                Icon(Icons.close, size: 18, color: ThemeConfig.appColor),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _contactTile(String title, Channel channel) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ChatScreen(channel: channel)),
        );
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              ),
            ),
            Icon(Icons.chevron_right, size: 18),
          ],
        ),
      ),
    );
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
  final TextEditingController _textController = TextEditingController();
  File? selectedImage;

  @override
  void initState() {
    super.initState();
    channel = widget.channel;

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await channel.query(
        watch: true,
        state: true,
        messagesPagination: const PaginationParams(limit: 50),
      );
      setState(() {});
    });
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      selectedImage = File(picked.path);
      setState(() {});
    }
  }

  Future<void> _sendMessage() async {
    final text = _textController.text.trim();
    if (text.isEmpty && selectedImage == null) return;

    List<Attachment> attachments = [];

    if (selectedImage != null) {
      attachments.add(
        Attachment(
          type: 'image',
          extraData: {'local_path': selectedImage!.path},
        ),
      );
    }

    await channel.sendMessage(
      Message(text: text.isNotEmpty ? text : null, attachments: attachments),
    );

    selectedImage = null;
    _textController.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    final channelName =
        channel.extraData['name']?.toString() ?? channel.cid ?? "Chat";

    return StreamChannel(
      channel: channel,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              //---------------- HEADER ----------------
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: Colors.black87)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      t.chatTitle,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Row(
                        children: [
                          Text("Close", style: ThemeConfig.primary12large),
                          SizedBox(width: 4),
                          Icon(
                            Icons.close,
                            size: 18,
                            color: ThemeConfig.appColor,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              //---------------- SUB HEADER ----------------
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.arrow_back_ios,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      channelName,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),

              //---------------- MESSAGE LIST ----------------
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: ThemeConfig.whiteColor),
                  ),
                  child: StreamMessageListView(
                    showFloatingDateDivider: true,

                    messageBuilder: (context, details, messages, defaultMessageWidget) {
                      final msg = details.message;
                      if (msg.attachments.isNotEmpty) {
                        final at = msg.attachments.first;

                        // Local image preview
                        if (at.extraData['local_path'] != null) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Align(
                              alignment: details.isMyMessage
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.file(
                                  File(at.extraData['local_path'] as String),
                                  width: 180,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          );
                        }
                      }

                      return Align(
                        alignment: details.isMyMessage
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Column(
                          crossAxisAlignment: details.isMyMessage
                              ? CrossAxisAlignment.end
                              : CrossAxisAlignment.start,
                          children: [
                            //---------------- BUBBLE ----------------
                            Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: details.isMyMessage
                                    ? const Color(0xff9ECFEF)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: details.isMyMessage
                                    ? null
                                    : Border.all(color: Colors.grey.shade300),
                              ),
                              child: Text(
                                msg.text ?? "",
                                style: TextStyle(
                                  color: details.isMyMessage
                                      ? Colors.white
                                      : Colors.black87,
                                  fontSize: 14,
                                ),
                              ),
                            ),

                            //---------------- TIME + NAME + DATE ----------------
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 12,
                                right: 12,
                                bottom: 4,
                              ),
                              child: Text(
                                "${_formatTimeAgo(msg.createdAt)} – ${msg.user?.name ?? ''} – ${_formatFullDate(msg.createdAt)}",
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),

              //---------------- INPUT BAR ----------------
              Container(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: Color(0xffe5e5e5))),
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: pickImage,
                      child: Container(
                        height: 46,
                        width: 46,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.attach_file,
                          color: Colors.grey.shade700,
                          size: 22,
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Container(
                        height: 46,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: TextField(
                          controller: _textController,
                          onChanged: (_) => setState(() {}),
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: "Type your message...",
                            hintStyle: TextStyle(color: Colors.grey),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    GestureDetector(
                      onTap: _sendMessage,
                      child: Container(
                        height: 46,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: _textController.text.trim().isEmpty
                              ? Colors.grey.shade300
                              : Colors.blue,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            "Send Message",
                            style: TextStyle(
                              color: _textController.text.trim().isEmpty
                                  ? Colors.grey.shade600
                                  : Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- TIME AGO ----------------
  String _formatTimeAgo(DateTime time) {
    final diff = DateTime.now().difference(time);

    if (diff.inSeconds < 60) return "Just now";
    if (diff.inMinutes < 60) return "${diff.inMinutes} minute ago";
    if (diff.inHours < 24) return "${diff.inHours} hour ago";
    if (diff.inDays < 7) return "${diff.inDays} day ago";

    return "${time.day}/${time.month}/${time.year}";
  }

  // ---------------- FULL DATE ----------------
  String _formatFullDate(DateTime time) {
    final months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];

    return "${time.day} ${months[time.month - 1]} ${time.year} "
        "${time.hour.toString().padLeft(2, '0')}:"
        "${time.minute.toString().padLeft(2, '0')}:"
        "${time.second.toString().padLeft(2, '0')}";
  }
}

import 'package:flutter/material.dart';
import 'package:medcub/modules/home/view/activestransport_tab.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'modules/home/view/home_view.dart';
import 'modules/home/view/TransportFullScreen.dart';
import 'modules/chat/chat_list_screen.dart';


class MainTabs extends StatefulWidget {
  final StreamChatClient client;
  const MainTabs({super.key, required this.client});

  @override
  State<MainTabs> createState() => _MainTabsState();
}

class _MainTabsState extends State<MainTabs> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          HomeScreen(client: widget.client),
          TransportTabScreen(client: widget.client),
          ChannelListScreen(client: widget.client),
        ],
      ),

      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}

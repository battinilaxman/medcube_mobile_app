import 'package:flutter/material.dart';
import 'package:medcub/core/const_img.dart';
import 'package:medcub/core/theme.dart';
import 'package:medcub/modules/chat/chat_list_screen.dart';
import 'package:medcub/modules/home/view/TransportFullScreen.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:medcub/l10n/app_localizations.dart'; // <-- added

class HomeScreen extends StatelessWidget {
  final StreamChatClient client;
  const HomeScreen({super.key, required this.client});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: ThemeConfig.whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            // ---------------- TOP HEADER ----------------
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(Images.medcubelogo, height: h * 0.05, width: 150),

                  // USER BADGE
                  Container(
                    height: h * 0.05,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 12, right: 12),
                      child: Row(
                        children: [
                          Text("John Connor", style: ThemeConfig.black14large),
                          const SizedBox(width: 8),
                          CircleAvatar(
                            radius: h * 0.025,
                            backgroundImage: AssetImage("assets/user.png"),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Divider(height: h * 0.01, thickness: 1),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: h * 0.03),

                    // GREETING
                    Text(
                      t.homeWelcome("John"), // <-- localized
                      style: ThemeConfig.grey30bold,
                    ),

                    SizedBox(height: h * 0.03),

                    Text(
                      t.homeAcceptedTransport, // <-- localized
                      style: ThemeConfig.black16light,
                    ),

                    SizedBox(height: h * 0.03),

                    // FIRST CARD
                    TransportCard(
                      title: "Transport 175 - Alarm Center X",
                      badgeCount: 1,
                      date: "Madrid, ES → Stockholm, SE, 15 Oct - 17 Oct",
                      timelineStatus: "IN PROGRESS",
                      timelinePercent: "10%",
                      description: "Escort flying to Pickup City",
                    ),

                    SizedBox(height: h * 0.03),

                    Text(
                      t.homeRequestedTransport, // <-- localized
                      style: ThemeConfig.black16light,
                    ),

                    SizedBox(height: h * 0.03),

                    // SECOND CARD
                    TransportCard(
                      title: "Transport 214 - Alarm Center X",
                      badgeCount: 2,
                      date: "Madrid, ES → Stockholm, SE, 15 Oct - 17 Oct",
                      timelineStatus: "",
                      timelinePercent: "",
                      description: "",
                      showTimeline: false,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // ---------------- BOTTOM NAV BAR ----------------
      bottomNavigationBar: BottomNavBar(
        currentIndex: 0,
        onTap: (index) {
          switch (index) {
            case 0:
              break;

            case 1:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => TransportScreen(client: client),
                ),
              );
              break;

            case 2:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => ChannelListScreen(client: client),
                ),
              );
              break;
          }
        },
      ),
    );
  }
}

class TransportCard extends StatelessWidget {
  final String title;
  final int badgeCount;
  final String date;
  final String timelineStatus;
  final String timelinePercent;
  final String description;
  final bool showTimeline;

  const TransportCard({
    super.key,
    required this.title,
    required this.badgeCount,
    required this.date,
    required this.timelineStatus,
    required this.timelinePercent,
    required this.description,
    this.showTimeline = true,
  });

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ThemeConfig.appColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row with title + badge
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text(title, style: ThemeConfig.white16bold)),
              CircleAvatar(
                radius: 12,
                backgroundColor: Colors.red,
                child: Text(
                  badgeCount.toString(),
                  style: ThemeConfig.white14bold,
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                Icons.chevron_right,
                color: ThemeConfig.whiteColor,
                size: 26,
              ),
            ],
          ),

          SizedBox(height: h * 0.03),

          Text(date, style: ThemeConfig.white14light),

          if (showTimeline) ...[
            SizedBox(height: h * 0.03),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: ThemeConfig.whiteColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                "$timelineStatus ($timelinePercent)",
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: h * 0.03),
            Text(description, style: ThemeConfig.white14light),
          ],
        ],
      ),
    );
  }
}

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Container(
      height: 120,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff008000), Color(0xff41AF5F), Color(0xff91C855)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          bottomItem(Icons.home, t.navHome, 0),
          bottomItem(Icons.flight_takeoff, t.navTransports, 1),
          bottomItem(Icons.message, t.navMessages, 2),
        ],
      ),
    );
  }

  Widget bottomItem(IconData icon, String title, int index) {
    final bool isSelected = currentIndex == index;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 10),
          Icon(
            icon,
            size: 28,
            color: isSelected ? ThemeConfig.whiteColor : Colors.white70,
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: TextStyle(
              color: isSelected ? ThemeConfig.whiteColor : Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

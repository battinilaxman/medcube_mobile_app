// ================= HOME SCREEN WITH HISTORY ADDED =================

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medcub/core/const_img.dart';
import 'package:medcub/core/provider/locale_provider.dart';
import 'package:medcub/core/storageservice/storage_service.dart';
import 'package:medcub/core/theme.dart';
import 'package:medcub/l10n/app_localizations.dart';
import 'package:medcub/models/transport_model.dart';
import 'package:medcub/modules/auth/data/auth_provider.dart';
import 'package:medcub/modules/auth/views/login_view.dart';
import 'package:medcub/modules/home/data/transport_provider.dart';
import 'package:medcub/modules/home/view/TransportFullScreen.dart';
import 'package:medcub/modules/profile/data/profile_providers.dart';
import 'package:medcub/modules/transport_details/data/transport_details_provider.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:shimmer/shimmer.dart';

import '../../transport_details/views/transport_details_page.dart';

class HomeScreen extends ConsumerWidget {
  final StreamChatClient client;
  const HomeScreen({super.key, required this.client});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Load profile automatically on first screen
ref.listen(profileNotifierProvider, (prev, next) {
  if (prev == null) {
    ref.read(profileNotifierProvider.notifier).loadProfile();
  }
});

    final h = MediaQuery.of(context).size.height;
    final t = AppLocalizations.of(context)!;

    final activeState = ref.watch(activeTransportProvider);
    final pendingState = ref.watch(pendingTransportProvider);

    // ⭐ NEW — WATCH HISTORY
    final historyState = ref.watch(historyTransportProvider);

    return Scaffold(
      backgroundColor: ThemeConfig.whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            _header(context, h, ref),
            Divider(height: h * 0.01, thickness: 1),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // ---------------- ACTIVE ----------------
                    activeState.when(
                      loading: () => _shimmerList(h),
                      error: (_, __) => Center(child: Text("Error loading active transports")),
                      data: (list) => _buildActiveTransports(context, list, t, h),
                    ),

                    const SizedBox(height: 20),

                    // ---------------- PENDING ----------------
                    pendingState.when(
                      loading: () => _shimmerList(h),
                      error: (_, __) => Center(child: Text("Error loading pending transports")),
                      data: (list) => _buildPendingTransports(context, list, t, h),
                    ),

                    const SizedBox(height: 20),

                    // ⭐⭐⭐ ---------------- HISTORY SECTION ----------------
                    historyState.when(
                      loading: () => _shimmerList(h),
                      error: (_, __) => Center(child: Text("Error loading history transports")),
                      data: (list) => _buildHistoryTransports(context, list, t, h),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =====================================================================
  // SHIMMER
  // =====================================================================

  Widget _shimmerList(double h) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(children: List.generate(3, (_) => _shimmerCard(h))),
    );
  }

  Widget _shimmerCard(double h) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  // =====================================================================
  // HEADER WITH PROFILE MENU
  // =====================================================================

 Widget _header(BuildContext context, double h, WidgetRef ref) {
  final profileState = ref.watch(profileNotifierProvider);

  String userName = "Loading...";
  String avatar = Images.profileimage;

  profileState.when(
    loading: () {
      userName = "Loading...";
    },
    error: (_, __) {
      userName = "Unknown User";
    },
    data: (profile) {
      userName = "${profile.firstName ?? ''} ${profile.lastName ?? ''}".trim();
      if (userName.isEmpty) userName = "User";
    },
  );

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset(Images.medcubelogo, height: h * 0.05, width: 150),

        GestureDetector(
          onTap: () => _showProfileMenu(context, ref),
          child: Container(
            height: h * 0.05,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  /// ⭐ Dynamic user name here
                  Text(
                    userName,
                    style: ThemeConfig.black14large,
                  ),

                  const SizedBox(width: 8),

                  /// ⭐ Dynamic Profile Avatar (Your API does not provide image yet, so using default)
                  CircleAvatar(
                    radius: h * 0.015,
                    backgroundImage: AssetImage(avatar),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}


 void _showProfileMenu(BuildContext context, WidgetRef ref) {
  showDialog(
    context: context,
    barrierDismissible: true,
    barrierColor: Colors.black26,
    builder: (_) {
      return Align(
        alignment: Alignment.topRight,
        child: Padding(
          padding: const EdgeInsets.only(top: 80, right: 20),
          child: Material(
            color: Colors.transparent,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                child: Container(
                  width: 230,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.85),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.12),
                        blurRadius: 20,
                        offset: Offset(0, 8),
                      )
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _menuItem(
                        icon: Icons.language,
                        title: "Language",
                        onTap: () {
                          Navigator.pop(context);
                          _showLanguagePopup(context, ref);
                        },
                      ),
                      _divider(),

                      _menuItem(
                        icon: Icons.support_agent,
                        title: "Support",
                        onTap: () {
                          Navigator.pop(context);
                          _showSupportPopup(context);
                        },
                      ),
                      _divider(),

                      _menuItem(
                        icon: Icons.logout,
                        title: "Logout",
                        onTap: () {
                          Navigator.pop(context);
                          _showLogoutPopup(context, ref);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}

Widget _divider() {
  return Container(
    height: 1,
    width: double.infinity,
    margin: const EdgeInsets.symmetric(horizontal: 12),
    color: Colors.black12,
  );
}




 Widget _menuItem({
  required IconData icon,
  required String title,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    splashColor: Colors.black12,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: ThemeConfig.appColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: ThemeConfig.appColor, size: 22),
          ),

          const SizedBox(width: 12),

          Text(
            title,
            style: ThemeConfig.black16medium.copyWith(fontSize: 15),
          ),
        ],
      ),
    ),
  );
}



  // =====================================================================
  // LANGUAGE, SUPPORT & LOGOUT POPUPS (UNCHANGED)
  // =====================================================================

  void _showLanguagePopup(BuildContext context, WidgetRef ref) {
    Locale selected = ref.watch(localeProvider);

    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: StatefulBuilder(builder: (context, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Select Language", style: ThemeConfig.black18medium),
                  const SizedBox(height: 18),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<Locale>(
                        value: selected,
                        items: const [
                          DropdownMenuItem(value: Locale('en'), child: Text("English")),
                          DropdownMenuItem(value: Locale('fr'), child: Text("French")),
                          DropdownMenuItem(value: Locale('es'), child: Text("Spanish")),
                        ],
                        onChanged: (val) => setState(() => selected = val!),
                      ),
                    ),
                  ),

                  const SizedBox(height: 22),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: ThemeConfig.appColor),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () => Navigator.pop(context),
                          child: Text("Cancel", style: ThemeConfig.black14medium),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ThemeConfig.appColor,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: () {
                            ref.read(localeProvider.notifier).state = selected;
                            Navigator.pop(context);
                          },
                          child: Text("Save", style: ThemeConfig.white16medium),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            }),
          ),
        );
      },
    );
  }

  void _showSupportPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: ThemeConfig.whiteColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
             Image.asset(Images.support, height: 100),
              const SizedBox(height: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ThemeConfig.appColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => Navigator.pop(context),
                child: Text("Close", style: ThemeConfig.white16medium),
              ),
            ],
          ),
        ),
      ),
    );
  }

 void _showLogoutPopup(BuildContext parentContext, WidgetRef ref) {
  final rootContext = Navigator.of(parentContext, rootNavigator: true).context;

  showDialog(
    context: parentContext,
    barrierDismissible: true,
    builder: (_) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.logout, size: 32, color: Colors.redAccent),
              ),

              SizedBox(height: 18),
              Text("Logout", style: ThemeConfig.black18medium),
              SizedBox(height: 10),
              Text("Are you sure you want to logout?", style: ThemeConfig.black14light),
              SizedBox(height: 25),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(rootContext),
                      child: Text("Cancel", style: ThemeConfig.black14medium),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ThemeConfig.appColor,
                      ),
                      onPressed: () async {
                        

                        try {
                          await ref.read(authNotifierProvider.notifier).logout();
                          Navigator.pop(rootContext); // instant close

                          Navigator.of(rootContext, rootNavigator: true)
                              .pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (_) => LoginScreen(client: client),
                            ),
                            (_) => false,
                          );

                        } catch (e) {
                          ScaffoldMessenger.of(rootContext).showSnackBar(
                            SnackBar(content: Text(e.toString())),
                          );
                        }
                      },
                      child: Text("Logout", style: ThemeConfig.white16medium),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      );
    },
  );
}





  // =====================================================================
  // ACTIVE TRANSPORTS
  // =====================================================================

  Widget _buildActiveTransports(
    BuildContext context,
    List<Transportmodel> list,
    AppLocalizations t,
    double h,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(t.homeWelcome("John"), style: ThemeConfig.grey30bold),
          SizedBox(height: h * 0.02),

          Text(t.homeAcceptedTransport, style: ThemeConfig.black16light),
          SizedBox(height: h * 0.02),

          if (list.isNotEmpty)
            ...list.map(
              (item) => GestureDetector(
                onTap: () => _openDetails(context, item),
                child: TransportCard(
                  title: "Transport ${item.transportId.toString().substring(item.transportId.toString().length - 3)} - ${item.alarmCenter}",
                  date: "${item.from} → ${item.to}",
                  timeRange: "${formatDateTime(item.timeStart)} – ${formatDateTime(item.timeEnd)}",
                  badgeCount: 1,
                  timelineStatus: item.contextualStatus ?? "",
                  timelinePercent: "",
                  description: item.stepLevel ?? "",
                ),
              ),
            )
          else
            Text("No active transports available."),
        ],
      ),
    );
  }

  // =====================================================================
  // PENDING
  // =====================================================================

  Widget _buildPendingTransports(
    BuildContext context,
    List<Transportmodel> list,
    AppLocalizations t,
    double h,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(t.homeRequestedTransport, style: ThemeConfig.black16light),
          SizedBox(height: h * 0.02),

          if (list.isNotEmpty)
            ...list.map(
              (item) => GestureDetector(
                onTap: () => _openDetails(context, item),
                child: TransportCard(
                    title: "Transport ${item.transportId.toString().substring(item.transportId.toString().length - 3)} - ${item.alarmCenter}",
                  date: "${item.from ?? '---'} → ${item.to ?? '---'}",
                  timeRange: item.timeWindow ?? "",
                  badgeCount: 0,
                  timelineStatus: item.contextualStatus ?? "",
                  timelinePercent: "",
                  description: item.stepLevel ?? "",
                  showTimeline: false,
                ),
              ),
            )
          else
            Text("No pending transports available."),
        ],
      ),
    );
  }

  // =====================================================================
  // ⭐⭐⭐ HISTORY SECTION
  // =====================================================================

  Widget _buildHistoryTransports(
    BuildContext context,
    List<Transportmodel> list,
    AppLocalizations t,
    double h,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("History Transports", style: ThemeConfig.black16light),
          SizedBox(height: h * 0.02),

          if (list.isNotEmpty)
            ...list.map(
              (item) => GestureDetector(
                onTap: () => _openDetails(context, item),
                child: TransportCard(
                    title: "Transport ${item.transportId.toString().substring(item.transportId.toString().length - 3)} - ${item.alarmCenter}",
                  date: "${item.from ?? '---'} → ${item.to ?? '---'}",
                  timeRange: "${item.timeWindow ?? ''}",
                  badgeCount: 0,
                  timelineStatus: item.contextualStatus ?? "",
                  timelinePercent: "",
                  description: item.stepLevel ?? "",
                  showTimeline: false,
                ),
              ),
            )
          else
            Text("No history transports available."),
        ],
      ),
    );
  }

  // =====================================================================
  // NAVIGATION
  // =====================================================================

  void _openDetails(BuildContext context, Transportmodel item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TransportDetailsPage(
          client: client,
          transport: item,
        ),
      ),
    );
  }

  // Date formatter
  String formatDateTime(DateTime? dt) {
    if (dt == null) return "";
    final month = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
    return "${dt.day.toString().padLeft(2, '0')} ${month[dt.month - 1]}";
  }
}






// ------------------- UPDATED TRANSPORT CARD -------------------

class TransportCard extends StatelessWidget {
  final String title;
  final int badgeCount;
  final String date;
  final String timeRange;
  final String timelineStatus;
  final String timelinePercent;
  final String description;
  final bool showTimeline;

  const TransportCard({
    super.key,
    required this.title,
    required this.badgeCount,
    required this.date,
    required this.timeRange,
    required this.timelineStatus,
    required this.timelinePercent,
    required this.description,
    this.showTimeline = true,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final h = MediaQuery.of(context).size.height;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ThemeConfig.appColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,   // ⭐ CENTER THE CHEVRON
        children: [
          
          // LEFT SIDE (TEXTS)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ⭐ Title
                Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(
      child: Text(
        title,
        style: ThemeConfig.white18bold,
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
      ),
    ),
    if (badgeCount > 0) ...[
      const SizedBox(width: 6),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          badgeCount.toString(),
          style: const TextStyle(
            fontSize: 12,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ]
  ],
),

                SizedBox(height: h * 0.002),

                // ⭐ From → To
               Row(
  children: [
    Flexible(
      child: Text(
        "$date • $timeRange",
        style: ThemeConfig.white12light,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    ),
  ],
),

                SizedBox(height: h * 0.005),

                if (showTimeline) ...[
                  SizedBox(height: h * 0.002),

                  Row(
                    children: [
                      // Text(t.tsMissionTimeline, style: ThemeConfig.white16bold),
                      Text("Mission Timeline", style: ThemeConfig.white16bold),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          timelineStatus,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: h * 0.004),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(t.tsEscortFlying, style: ThemeConfig.white14bold)),
                ],
              ],
            ),
          ),

          // ⭐ CHEVRON ICON CENTERED
          Icon(
            Icons.chevron_right,
            color: Colors.white,
            size: 40,          // ⭐ INCREASED SIZE
          ),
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
      height: 120,   // ⭐ Increased height to avoid overflow
      padding: const EdgeInsets.only(top: 16, bottom: 12), // ⭐ Added bottom padding
      decoration: BoxDecoration(
        color: const Color(0xffE5EEF2),   // Client-required secondary color
        border: Border.all(
          color: ThemeConfig.appColor,    // Green border around the nav bar
          width: 2,
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(38),
          topRight: Radius.circular(38),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _item(Icons.home_outlined, t.navHome, 0),
          _item(Icons.flight_takeoff_outlined, t.navTransports, 1),
          _item(Icons.message_outlined, t.navMessages, 2),
        ],
      ),
    );
  }

  Widget _item(IconData icon, String label, int index) {
    bool active = (currentIndex == index);

    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ⭐ Circular Icon Button
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: active ? ThemeConfig.appColor : Colors.white,
              border: Border.all(
                color: ThemeConfig.appColor,
                width: 2,
              ),
            ),
            child: Center(
              child: Icon(
                icon,
                size: 26,
                color: active ? Colors.white : Colors.black87,
                shadows: [
                  Shadow(
                    offset: Offset(0, 0),
                    blurRadius: 2,
                    color: Colors.black.withOpacity(0.45), // ⭐ Icon outline effect
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 4), // ⭐ Reduced space

          // ⭐ Label Text
          Text(
            label,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

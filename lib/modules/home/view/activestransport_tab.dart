import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medcub/core/const_img.dart';
import 'package:medcub/core/provider/locale_provider.dart';
import 'package:medcub/core/storageservice/storage_service.dart';
import 'package:medcub/core/theme.dart';
import 'package:medcub/l10n/app_localizations.dart';
import 'package:medcub/modules/auth/data/auth_provider.dart';
import 'package:medcub/modules/auth/views/login_view.dart';
import 'package:medcub/modules/home/data/transport_provider.dart';
import 'package:medcub/modules/home/view/TransportFullScreen.dart';
import 'package:medcub/modules/home/view/home_view.dart';
import 'package:medcub/modules/profile/data/profile_providers.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../../transport_details/views/transport_details_page.dart';

class TransportTabScreen extends ConsumerStatefulWidget {
  final StreamChatClient client;   // ⭐ ADD THIS BACK

  const TransportTabScreen({super.key, required this.client});

  @override
  ConsumerState<TransportTabScreen> createState() => _TransportTabScreenState();
}


class _TransportTabScreenState extends ConsumerState<TransportTabScreen> {

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(profileNotifierProvider.notifier).loadProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
   ref.listen(profileNotifierProvider, (previous, next) {
  if (previous == null) {
    ref.read(profileNotifierProvider.notifier).loadProfile();
  }
});

    final t = AppLocalizations.of(context)!;
    final h = MediaQuery.of(context).size.height;

    final activeState = ref.watch(activeTransportProvider);

    return Scaffold(
      backgroundColor: ThemeConfig.whiteColor,

      body: Column(
        children: [
          SizedBox(height: h * 0.05),
          // 🔥 Home Page style header
       _header(context, h, ref, widget.client),

         Divider(height: h * 0.01, thickness: 1),

          const SizedBox(height: 10),

          // Expanded content area
          Expanded(
            child: activeState.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, __) =>
                  const Center(child: Text("Error loading transport")),
              data: (list) {
                // TEMP: show all transports like homepage
                final activeList = list;

                if (activeList.isEmpty) {
                  return const Center(child: Text("No active transports"));
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: activeList.length,
                  itemBuilder: (context, index) {
                    final item = activeList[index];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: SizedBox(
                        height: h * 0.18,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => TransportDetailsPage(
                                    client: widget.client,
                                    transport: item,
                                ),
                              ),
                            );
                          },
                          child: TransportCard(
                            title:
                                "Transport ${item.transportId.toString().substring(item.transportId.toString().length - 3)} - ${item.alarmCenter}",
                            date: "${item.from} → ${item.to}",
                            timeRange:
                                "${_format(item.timeStart)} – ${_format(item.timeEnd)}",
                            badgeCount: 1,
                            timelineStatus: item.contextualStatus ?? "",
                            timelinePercent: "",
                            description: item.stepLevel ?? "",
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _format(DateTime? dt) {
    if (dt == null) return "";
    final months = [
      "Jan","Feb","Mar","Apr","May","Jun",
      "Jul","Aug","Sep","Oct","Nov","Dec"
    ];
    return "${dt.day.toString().padLeft(2, '0')} ${months[dt.month - 1]}";
  }
}

//////////////////////////////////////////////////////////////////////////
/// 🔥 SAME HEADER AS HOMEPAGE
//////////////////////////////////////////////////////////////////////////

Widget _header(
    BuildContext context,
    double h,
    WidgetRef ref,
    StreamChatClient client,
  ) {
  final profileState = ref.watch(profileNotifierProvider);

  String name = "Loading..."; // default
  String avatar = Images.profileimage; // default asset

  profileState.when(
    loading: () {
      name = "Loading...";
      avatar = Images.profileimage;
    },
    error: (_, __) {
      name = "Unknown User";
      avatar = Images.profileimage;
    },
    data: (profile) {
  name = "${profile.firstName ?? ''} ${profile.lastName ?? ''}".trim();
  if (name.isEmpty) name = "User";
  avatar = Images.profileimage;
},

  );

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset(Images.medcubelogo, height: h * 0.05, width: 150),

        GestureDetector(
          onTap: () => _showProfileMenu(context, ref, client),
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
                  /// ⭐ DYNAMIC USER NAME HERE
                  Text(
                    name,
                    style: ThemeConfig.black14large,
                  ),

                  SizedBox(width: 8),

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

 void _showProfileMenu(BuildContext context, WidgetRef ref, StreamChatClient client) {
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
                          _showLogoutPopup(context, ref, client);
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

 void _showLogoutPopup(BuildContext parentContext, WidgetRef ref, StreamChatClient client) {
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

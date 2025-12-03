import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:medcub/core/const_img.dart';
import 'package:medcub/core/routes.dart';
import 'package:medcub/core/theme.dart';
import 'package:medcub/main.dart';
import 'package:medcub/main_navigation.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

// Import localization
import 'package:medcub/l10n/app_localizations.dart';

class NotificationPermissionScreen extends StatefulWidget {
  final StreamChatClient? client;

  const NotificationPermissionScreen({super.key, required this.client});

  @override
  State<NotificationPermissionScreen> createState() => _NotificationPermissionScreenState();
}

class _NotificationPermissionScreenState extends State<NotificationPermissionScreen> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!; // Localization instance
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: ThemeConfig.whiteColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // TOP CURVED IMAGE
            ClipPath(
              clipper: CurveClipper(),
              child: Container(
                height: h * 0.30,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(Images.landingimage),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            SizedBox(height: h * 0.05),

            // LOGO
            Image.asset(Images.medcubelogo, height: h * 0.07),

            SizedBox(height: h * 0.07),

            // LOCALIZED TITLE
            Text(t.notificationTitle, style: ThemeConfig.secondary30bold),

            SizedBox(height: h * 0.05),

            Icon(
              Icons.message_outlined,
              size: 80,
              color: ThemeConfig.appColorLight,
            ),

            SizedBox(height: h * 0.04),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  // LOCALIZED TEXT 1
                  Text(
                    t.notificationEnable,
                    textAlign: TextAlign.center,
                    style: ThemeConfig.black14bold,
                  ),
                  SizedBox(height: h * 0.02),

                  // LOCALIZED TEXT 2
                  Text(
                    t.notificationMessage,
                    textAlign: TextAlign.center,
                    style: ThemeConfig.black14bold,
                  ),
                ],
              ),
            ),

            SizedBox(height: h * 0.04),
            

            // NEXT BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: GestureDetector(
                onTap: () {
                  NavigationService().navigatePage(
                    MainTabs(client: widget.client!), // ⭐ GLOBAL FIX
                    replaceAll: true,
                  );
                },
                child: Container(
                  height: h * 0.07,
                  width: double.infinity,
                  decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40),
                  color: ThemeConfig.appColorLight,
                  ),
                  child: Center(
                    child: Text(
                      t.notificationNext, // LOCALIZED BUTTON TEXT
                      style: ThemeConfig.white16large,
                    ),
                  ),
                ),
              ),
            ),

            // SizedBox(height: h * 0.04),
          ],
        ),
      ),
    );
  }
}

// SAME CURVE CLIPPER FROM YOUR PROJECT
class CurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 40);
    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 40,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}



import 'package:flutter/material.dart';
import 'package:medcub/core/const_img.dart';
import 'package:medcub/core/routes.dart';
import 'package:medcub/core/storageservice/storage_service.dart';
import 'package:medcub/core/theme.dart';
import 'package:medcub/main_navigation.dart';
import 'package:medcub/modules/auth/views/login_view.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class SplashView extends StatefulWidget {
  final StreamChatClient client;
  const SplashView({super.key, required this.client});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    await Future.delayed(const Duration(seconds: 2));

    final token = await StorageService.getToken();

    if (token != null && token.isNotEmpty) {
      NavigationService().navigatePage(
        MainTabs(client: widget.client),
        replaceAll: true,
      );
    } else {
      NavigationService().navigatePage(
        LoginScreen(client: widget.client),
        replaceAll: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
   

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          /// 📌 FULL-SCREEN IMAGE WITH BEAUTIFUL CROPPING
          Positioned.fill(
            child: FittedBox(
              fit: BoxFit.cover,
              alignment: const Alignment(0.8, 0.2), 
              // Right side focus — shows boy cleanly
              child: Image.asset(
                Images.splashImage,
              ),
            ),
          ),

          /// ✨ GRADIENT OVERLAY FOR PREMIUM LOOK
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withOpacity(0.6),
                    Colors.white.withOpacity(0.1),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),

          /// 🔥 CENTER LOGO
          // Positioned(
          //   bottom: screenH * 0.12,
          //   left: 0,
          //   right: 0,
          //   child: Column(
          //     children: [
          //       Image.asset(
          //         Images.splashImage, // place your own logo here
          //         height: 70,
          //       ),
          //       const SizedBox(height: 10),
          //       Text(
          //         "MedCube • Confidential",
          //         style: TextStyle(
          //           fontSize: 14,
          //           color: Colors.grey.shade700,
          //           letterSpacing: 0.5,
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }
}

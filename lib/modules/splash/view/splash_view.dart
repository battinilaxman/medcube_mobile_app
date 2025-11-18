import 'package:flutter/material.dart';
import 'package:medcub/core/const_img.dart';
import 'package:medcub/core/routes.dart';
import 'package:medcub/core/theme.dart';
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

    // Wait 2 seconds, then go to login screen
    Future.delayed(const Duration(seconds: 2), () {
     NavigationService().navigatePage(LoginScreen(client: widget.client,), replaceAll: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: ThemeConfig.whiteColor,
      body: Center(
        child: Image.asset(Images.medcubelogo, height: 70),
      ),
    );
  }
}

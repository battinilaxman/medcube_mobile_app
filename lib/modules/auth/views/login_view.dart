import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medcub/core/const_img.dart';
import 'package:medcub/core/provider/locale_provider.dart';
import 'package:medcub/core/routes.dart';
import 'package:medcub/core/theme.dart';
import 'package:medcub/l10n/app_localizations.dart';
import 'package:medcub/modules/auth/views/Notification_permission_screen.dart';
import 'package:medcub/modules/forgetpassword/view/forgetpassword.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import '../data/auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  final StreamChatClient? client;
  const LoginScreen({super.key, required this.client});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  bool isButtonActive = false;
  String? emailError;
  String? passwordError;
  bool _isPasswordVisible = false;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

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

    emailController.addListener(validateForm);
    passwordController.addListener(validateForm);
  }

  bool isValidEmail(String email) {
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
    );
    return emailRegex.hasMatch(email);
  }

  void validateForm() {
    final email = emailController.text.trim();
    final password = passwordController.text;

    // Email validation
    if (email.isEmpty) {
      emailError = null;
    } else if (!isValidEmail(email)) {
      emailError = "Enter a valid email";
    } else {
      emailError = null;
    }

    // 🔥 No password rules
    passwordError = null;

    // Button should activate if:
    //  email is valid AND password is NOT empty
    setState(() {
      isButtonActive = isValidEmail(email) && password.isNotEmpty;
    });
  }

  void showMessage(
    BuildContext context,
    String message, {
    bool isError = true,
  }) {
    final snackBar = SnackBar(
      content: Text(
        message,
        style: const TextStyle(color: Colors.white, fontSize: 14),
      ),
      backgroundColor: isError ? Colors.red : Colors.green,
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      duration: const Duration(seconds: 2),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final h = MediaQuery.of(context).size.height;
    final auth = ref.read(authNotifierProvider.notifier);

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: ThemeConfig.whiteColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // TOP BANNER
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Image.asset(Images.medcubelogo, height: 70),
                  SizedBox(height: h * 0.05),
                  Text(t.welcome, style: ThemeConfig.primary30large),
                  SizedBox(height: h * 0.02),
                  Text(
                    t.loginSubtitle,
                    textAlign: TextAlign.center,
                    style: ThemeConfig.black14medium,
                  ),
                  SizedBox(height: h * 0.03),
                  TextField(
                    controller: emailController,
                    decoration: InputDecoration(
                      hintText: t.emailHint,
                      errorText: emailError,
                      filled: true,
                      fillColor: ThemeConfig.whiteColor,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 18,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(40),
                        borderSide: const BorderSide(
                          color: Color.fromARGB(255, 186, 183, 183),
                          width: 1,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.02),
                  TextField(
                    controller: passwordController,
                    obscureText: !_isPasswordVisible,
                    decoration: InputDecoration(
                      hintText: t.passwordHint,
                      errorText: null,
                      filled: true,
                      fillColor: ThemeConfig.whiteColor,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 18,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(40),
                        borderSide: const BorderSide(
                          color: Color.fromARGB(255, 186, 183, 183),
                          width: 1,
                        ),
                      ),
                      // 👇 Added visibility toggle
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          setState(() {
                            _isPasswordVisible = !_isPasswordVisible;
                          });
                        },
                      ),
                    ),
                  ),
                  //✔---------------- LANGUAGE DROPDOWN ----------------
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        NavigationService().navigatePage(
                          const ForgetPasswordScreen(),
                        );
                      },
                      child: Text(
                        t.forgotPassword,
                        style: ThemeConfig.black14medium.copyWith(
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),
                  //✔---------------- LANGUAGE DROPDOWN ----------------
                  Align(
                    alignment: Alignment.centerRight,
                    child: DropdownButton<Locale>(
                      value: ref.watch(localeProvider),
                      underline: const SizedBox(),
                      icon: const Icon(Icons.language, color: Colors.black87),
                      items: const [
                        DropdownMenuItem(
                          value: Locale('en'),
                          child: Text("English"),
                        ),
                        DropdownMenuItem(
                          value: Locale('fr'),
                          child: Text("French"),
                        ),
                        DropdownMenuItem(
                          value: Locale('es'),
                          child: Text("Spanish"),
                        ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          ref.read(localeProvider.notifier).state = value;
                        }
                      },
                    ),
                  ),
                  SizedBox(height: h * 0.02),
                  // NEXT BUTTON
                  GestureDetector(
                    onTap: () async {
                      if (!isButtonActive) return;

                      try {
                        final success = await auth.login(
                          emailController.text.trim(),
                          passwordController.text.trim(),
                        );

                        if (success) {
                          showMessage(
                            context,
                            "Login Successful",
                            isError: false,
                          );
                          NavigationService().navigatePage(
                            NotificationPermissionScreen(
                              client: widget.client!,
                            ),
                            replaceAll: true,
                          );
                        }
                      } catch (e) {
                        showMessage(context, e.toString());
                      }
                    },

                    child: Container(
                      height: h * 0.07,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        color: isButtonActive
                            ? ThemeConfig.appColorLight
                            : Colors.black.withOpacity(0.15),
                      ),
                      child: Center(
                        child: Text(
                          t.nextButton,
                          style: TextStyle(
                            color: isButtonActive
                                ? ThemeConfig.whiteColor
                                : ThemeConfig.whiteColorLight,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // SizedBox(height: h * 0.05),
          ],
        ),
      ),
    );
  }
}

// CURVE CLIPPER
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

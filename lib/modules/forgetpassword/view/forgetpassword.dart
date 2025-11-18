import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medcub/core/routes.dart';
import 'package:medcub/l10n/app_localizations.dart';
import 'package:medcub/modules/forgetpassword/data/forget_password_provider.dart';
import 'package:medcub/modules/resetpassword/view/ResetPasswordScreen.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:medcub/core/theme.dart';


class ForgetPasswordScreen extends ConsumerStatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  ConsumerState<ForgetPasswordScreen> createState() =>
      _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends ConsumerState<ForgetPasswordScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  final FocusNode otpFocusNode = FocusNode();

  bool showOtpField = false;
  bool isEmailValid = false;
  bool isOtpValid = false;
  String receivedOtp = "";

  @override
  void initState() {
    super.initState();
    emailController.addListener(validateEmail);
    otpController.addListener(validateOtp);
  }

  void validateEmail() {
    setState(() {
      isEmailValid = emailController.text.contains("@");
    });
  }

  void validateOtp() {
    setState(() {
      isOtpValid = otpController.text.length == 6;
    });
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final t = AppLocalizations.of(context)!;
    final apiState = ref.watch(forgetPasswordProvider);

    apiState.when(
      data: (data) {
        if (data.isNotEmpty && !showOtpField) {
          // API SUCCESS → Show OTP
          receivedOtp = data["otp"] ?? "";
          setState(() => showOtpField = true);

          Future.delayed(const Duration(milliseconds: 300), () {
            FocusScope.of(context).requestFocus(otpFocusNode);
          });
        }
      },
      loading: () => null,
      error: (e, _) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e")),
        );
      },
    );

    return Scaffold(
      backgroundColor: ThemeConfig.whiteColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Localized title
              Text(
                t.fpTitle, // from app_en.arb & app_fr.arb
                style: ThemeConfig.primary30large,
              ),
              const SizedBox(height: 10),

              // 🔹 Localized subtitle
              Text(
                t.fpSubtitle,
                style: ThemeConfig.black14medium,
              ),

              const SizedBox(height: 40),

              // 🔹 EMAIL INPUT
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  hintText: t.fpEmailhint, // localized hint
                  filled: true,
                  fillColor: ThemeConfig.whiteColor,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 18,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: ThemeConfig.appColor,
                      width: 1.4,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // 🔹 SEND OTP BUTTON
              InkWell(
                onTap: () {
                  NavigationService().navigatePage(
                    ResetPasswordScreen(
                      email: emailController.text.trim(),
                      otp: receivedOtp,
                    ),
                  );

                  if (!isEmailValid) return;

                  ref
                      .read(forgetPasswordProvider.notifier)
                      .sendOtp(emailController.text.trim());
                },
                child: Container(
                  height: h * 0.06,
                  decoration: BoxDecoration(
                    color: isEmailValid
                        ? ThemeConfig.appColorLight
                        : Colors.black.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: apiState.isLoading
                        ? const CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          )
                        : Text(
                            t.fpSendotp, // localized button text
                            style: TextStyle(
                              color: isEmailValid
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
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medcub/core/routes.dart';
import 'package:medcub/core/theme.dart';
import 'package:medcub/l10n/app_localizations.dart';
import 'package:medcub/modules/auth/views/login_view.dart';
import 'package:medcub/modules/resetpassword/data/reset_password_provider.dart';
import 'package:medcub/modules/resetpassword/data/reset_password_state.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class ResetPasswordScreen extends ConsumerStatefulWidget {
  final String email;
  final String otp;

  const ResetPasswordScreen({
    super.key,
    required this.email,
    required this.otp,
  });

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final TextEditingController newPassController = TextEditingController();
  final TextEditingController confirmPassController = TextEditingController();
  final TextEditingController otpController = TextEditingController();

  bool obscureNew = true;
  bool obscureConfirm = true;
  bool isButtonActive = false;

  @override
  void initState() {
    super.initState();

    otpController.text = widget.otp;

    newPassController.addListener(validateForm);
    confirmPassController.addListener(validateForm);
  }

  bool isStrongPassword(String password) {
    return RegExp(
      r'^(?=.*?[A-Z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$',
    ).hasMatch(password);
  }

  void validateForm() {
    setState(() {
      isButtonActive =
          otpController.text.trim().length == 6 &&
              isStrongPassword(newPassController.text.trim()) &&
              newPassController.text.trim() ==
                  confirmPassController.text.trim();
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!; 
    final resetState = ref.watch(resetPasswordNotifierProvider);
    final resetNotifier = ref.read(resetPasswordNotifierProvider.notifier);

    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    // LISTENER
    ref.listen<ResetPasswordState>(resetPasswordNotifierProvider,
        (previous, next) {
      if (next.success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Password reset successful!")),
        );

        Future.delayed(const Duration(seconds: 1), () {
          NavigationService().navigatePage(
            LoginScreen(client: StreamChat.of(context).client),
            replaceAll: true,
          );
        });
      }

      if (!next.success && next.message.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.message)),
        );
      }
    });

    return Scaffold(
      backgroundColor: ThemeConfig.whiteColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: w * 0.07,
            vertical: h * 0.03,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text(t.rpTitle, style: ThemeConfig.primary30large),

              SizedBox(height: h * 0.01),

              Text(
                t.rpSubtitle(widget.email),
                style: ThemeConfig.black14medium,
              ),

              SizedBox(height: h * 0.05),

              /// OTP FIELD
              PinCodeTextField(
                appContext: context,
                controller: otpController,
                length: 6,
                keyboardType: TextInputType.number,
                enableActiveFill: true,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  fieldHeight: h * 0.065,
                  fieldWidth: w * 0.12,
                  borderRadius: BorderRadius.circular(14),
                  activeFillColor: ThemeConfig.whiteColor,
                  inactiveFillColor: ThemeConfig.transparent,
                  selectedFillColor: ThemeConfig.transparent,
                  activeColor: ThemeConfig.appColor,
                  selectedColor: ThemeConfig.appColor,
                  inactiveColor: ThemeConfig.greyColor,
                ),
                onChanged: (value) => validateForm(),
              ),

              SizedBox(height: h * 0.05),
              Text(
                t.rpTitle,
                style: ThemeConfig.black14medium,
              ),
              SizedBox(height: h * 0.02),
              /// NEW PASSWORD
              TextField(
                controller: newPassController,
                obscureText: obscureNew,
                decoration: InputDecoration(
                   hintText: t.rpNewPasswordHint,
                  filled: true,
                  fillColor: ThemeConfig.whiteColor,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: w * 0.05,
                    vertical: h * 0.02,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(40),
                    borderSide: const BorderSide(
                      color: Color.fromARGB(255, 186, 183, 183),
                      width: 1,
                    ),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      obscureNew ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () => setState(() {
                      obscureNew = !obscureNew;
                    }),
                  ),
                ),
              ),

              SizedBox(height: h * 0.03),
              
              /// CONFIRM PASSWORD
              TextField(
                controller: confirmPassController,
                obscureText: obscureConfirm,
                decoration: InputDecoration(
                  hintText: t.rpConfirmPasswordHint,
                  filled: true,
                  fillColor: ThemeConfig.whiteColor,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: w * 0.05,
                    vertical: h * 0.02,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(40),
                    borderSide: const BorderSide(
                      color: Color.fromARGB(255, 186, 183, 183),
                      width: 1,
                    ),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      obscureConfirm ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () => setState(() {
                      obscureConfirm = !obscureConfirm;
                    }),
                  ),
                ),
              ),

              SizedBox(height: h * 0.06),

              /// CONTINUE BUTTON
              InkWell(
                onTap: () async {
                  if (!isButtonActive) return;

                  await resetNotifier.resetUserPassword(
                    email: widget.email,
                    otp: otpController.text.trim(),
                    newPassword: newPassController.text.trim(),
                  );
                },
                child: Container(
                  height: h * 0.065,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: isButtonActive
                        ? ThemeConfig.appColorLight
                        : Colors.black.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: resetState.loading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                             t.rpContinue,
                            style: ThemeConfig.white16medium,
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

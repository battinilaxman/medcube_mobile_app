import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medcub/core/const_img.dart';
import 'package:medcub/core/theme.dart';
import 'package:medcub/core/storageservice/storage_service.dart';
import 'package:medcub/core/routes.dart';
import 'package:medcub/core/provider/locale_provider.dart';
import 'package:medcub/modules/auth/views/login_view.dart';
import 'package:medcub/modules/profile/views/edit_profile_view.dart';
// LOCALIZATION
import 'package:medcub/l10n/app_localizations.dart';
import 'package:medcub/modules/profile/views/notification_view.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class ProfileView extends ConsumerWidget {
  final String name;
  final String email;
  final String profileImage;
  final StreamChatClient client;

  const ProfileView({
    super.key,
    this.name = "John Doe",
    this.email = "johndoe@email.com",
    this.profileImage = "",
    required this.client,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final h = MediaQuery.of(context).size.height;
    // Localized strings
    final t = AppLocalizations.of(context)!;
    // Current Language
    Locale currentLocale = ref.watch(localeProvider);
    return Scaffold(
      backgroundColor: ThemeConfig.whiteColor,
      appBar: AppBar(
        backgroundColor: ThemeConfig.whiteColor,
        elevation: 0,
        centerTitle: true,
        title: Text(t.profileTitle, style: ThemeConfig.primary20medium),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: h * 0.02),

            /// ⭐ PROFILE IMAGE + NAME
            Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.grey.shade200,
                  backgroundImage: AssetImage(Images.profileimage),
                  // backgroundImage: profileImage.isNotEmpty
                  //     ? NetworkImage(profileImage)
                  //     : null,
                  // child: profileImage.isEmpty
                  //     ? const Icon(Icons.person, size: 50, color: Colors.grey)
                  //     : null,
                ),
                const SizedBox(height: 12),
                Text(name, style: ThemeConfig.primary18medium),
                const SizedBox(height: 4),
                Text(email, style: ThemeConfig.black14medium),
              ],
            ),
            SizedBox(height: h * 0.04),

            /// ⭐ GENERAL SECTION
            _buildSectionTitle(t.profileGeneral),
            _buildTile(
              icon: Icons.person_outline,
              title: t.profileEdit,
              onTap: () {
                NavigationService().navigatePage(const EditProfileView());
              },
            ),

            /// ⭐ LANGUAGE DROPDOWN
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: ThemeConfig.whiteColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              //✔---------------- LANGUAGE TILE ----------------
              child: ListTile(
                leading: Icon(
                  Icons.language,
                  color: ThemeConfig.appColorLight,
                  size: 26,
                ),
                title: Text(
                  t.profileLanguage,
                  style: ThemeConfig.black16medium,
                ),
                trailing: DropdownButton<Locale>(
                  value: currentLocale,
                  underline: const SizedBox(),
                  icon: const Icon(Icons.arrow_drop_down, color: Colors.black),
                  items: [
                    DropdownMenuItem(
                      value: const Locale('en'),
                      // child: Text(t.langEnglish),
                      child: Text("English"),
                    ),
                    DropdownMenuItem(
                      value: const Locale('fr'),
                      // child: Text(t.langFrench),
                      child: Text("French"),
                    ),
                    DropdownMenuItem(
                      value: const Locale('es'),
                      // child: Text(t.langSpanish),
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
              //✔---------------- NOTIFICATIONS TILE ----------------
            ),

            _buildTile(
              icon: Icons.notifications_none,
              title: t.profileNotifications,
              onTap: () {
                NavigationService().navigatePage(const AllNotificationScreen());
              },
            ),
            SizedBox(height: h * 0.03),

            /// ⭐ APP SECTION
            _buildSectionTitle(t.profileApp),
            _buildTile(
              icon: Icons.info_outline,
              title: t.profileAboutApp,
              onTap: () {},
            ),
            _buildTile(
              icon: Icons.support_agent_outlined,
              title: t.profileHelpSupport,
              onTap: () {},
            ),

            SizedBox(height: h * 0.03),

            /// ⭐ LOGOUT BUTTON
            _buildLogoutButton(context, t),
            SizedBox(height: h * 0.03),
          ],
        ),
      ),
    );
  }

  // ----------------------------------------

  Widget _buildSectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(text, style: ThemeConfig.primary16medium),
      ),
    );
  }

  Widget _buildTile({
    required IconData icon,
    required String title,
    Widget? trailing,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: ThemeConfig.whiteColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: ThemeConfig.appColorLight, size: 26),
        title: Text(title, style: ThemeConfig.black16medium),
        trailing: trailing ?? const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context, AppLocalizations t) {
    return GestureDetector(
      onTap: () async {
        _showLogoutDialog(context, t);
      },
      child: Container(
        height: 55,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.redAccent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(t.profileLogout, style: ThemeConfig.white16medium),
        ),
      ),
    );
  }

 void _showLogoutDialog(BuildContext context, AppLocalizations t) {
  showDialog(
    context: context,
    barrierDismissible: true, // tap outside to close
    builder: (_) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        insetPadding: const EdgeInsets.symmetric(horizontal: 30),
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: ThemeConfig.whiteColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ------------------ ICON ------------------
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.logout,
                  size: 32,
                  color: Colors.redAccent,
                ),
              ),

              const SizedBox(height: 18),

              // ------------------ TITLE ------------------
              Text(
                t.profileLogout,
                style: ThemeConfig.black18medium,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 10),

              // ------------------ MESSAGE ------------------
              Text(
                t.profileLogoutConfirm,
                style: ThemeConfig.black14light,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 25),

              // ------------------ BUTTONS ------------------
              Row(
                children: [
                  // CANCEL BUTTON
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.grey.shade300,
                            width: 1.2,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            t.cancel,
                            style: ThemeConfig.black14medium,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // LOGOUT BUTTON
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        await StorageService.clear();
                        NavigationService().navigatePage(
                          LoginScreen(client: 
                          client), // ⭐ GLOBAL FIX
                          replaceAll: true,
                        );
                      },
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xff008000),
                              Color(0xff41AF5F),
                              Color(0xff91C855),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            t.profileLogout,
                            style: ThemeConfig.white16medium,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
}

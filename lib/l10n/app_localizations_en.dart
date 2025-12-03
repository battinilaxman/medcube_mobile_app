// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get welcome => 'Welcome';

  @override
  String get loginSubtitle => 'Please log in using the credentials you already created on the MedCube platform.';

  @override
  String get emailHint => 'Your email address';

  @override
  String get passwordHint => 'Your password';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get nextButton => 'Next';

  @override
  String get fpTitle => 'Forgot Password?';

  @override
  String get fpSubtitle => 'Enter your registered email. We’ll send a verification code.';

  @override
  String get fpEmailhint => 'Enter your email';

  @override
  String get fpSendotp => 'Send OTP';

  @override
  String get rpTitle => 'Create New Password';

  @override
  String rpSubtitle(Object email) {
    return 'Enter OTP sent to $email';
  }

  @override
  String get rpNewPasswordHint => 'Enter new password';

  @override
  String get rpConfirmPasswordHint => 'Confirm password';

  @override
  String get rpContinue => 'Continue';

  @override
  String homeWelcome(Object name) {
    return 'Welcome $name!';
  }

  @override
  String get homeAcceptedTransport => 'You have accepted a transport:';

  @override
  String get homeRequestedTransport => 'You are requested for a transport:';

  @override
  String get navHome => 'Home';

  @override
  String get navTransports => 'Transports';

  @override
  String get navMessages => 'Messages';

  @override
  String get notificationTitle => 'Notifications';

  @override
  String get notificationEnable => 'Please enable notifications on your phone.';

  @override
  String get notificationMessage => 'This will allow you to see when you get new messages.';

  @override
  String get notificationNext => 'Next';

  @override
  String get tsCaseReference => 'Case Reference';

  @override
  String get tsTransportNumber => 'Transport';

  @override
  String get tsOverview => 'Transport Overview';

  @override
  String get tsMedicalInformation => 'Medical Information';

  @override
  String get tsRepatriationInformation => 'Repatriation Information';

  @override
  String get tsTravelPlan => 'Travel Plan';

  @override
  String get tsMissionTimeline => 'Mission Timeline:';

  @override
  String get tsInProgress => 'IN PROGRESS (10%)';

  @override
  String get tsEscortFlying => 'Escort flying to pickup city';

  @override
  String get tsUpdate => 'Update';

  @override
  String get tsEscort => 'Escort';

  @override
  String get tsEscortName => 'John Connor (Escort Nurse)';

  @override
  String get tsPortableOxygen => 'Portable oxygen';

  @override
  String get tsEscortFlight => 'Escort Flight';

  @override
  String get tsViewDetails => 'View Details';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileGeneral => 'General';

  @override
  String get profileEdit => 'Edit Profile';

  @override
  String get profileLanguage => 'Language';

  @override
  String get langEnglish => 'English';

  @override
  String get langFrench => 'French';

  @override
  String get profileNotifications => 'Notifications';

  @override
  String get profileApp => 'App';

  @override
  String get profileAboutApp => 'About App';

  @override
  String get profileHelpSupport => 'Help & Support';

  @override
  String get profileLogout => 'Logout';

  @override
  String get profileLogoutConfirm => 'Are you sure you want to logout?';

  @override
  String get cancel => 'Cancel';

  @override
  String get editProfileTitle => 'Edit Profile';

  @override
  String get editFullName => 'Full Name';

  @override
  String get editEmail => 'Email';

  @override
  String get editPhoneNumber => 'Phone Number';

  @override
  String get editSaveChanges => 'Save Changes';

  @override
  String get editProfileSuccess => 'Profile Updated Successfully';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEmpty => 'No notifications yet.';

  @override
  String get notificationsMarkAll => 'Mark all as read';

  @override
  String get notificationToday => 'Today';

  @override
  String get notificationYesterday => 'Yesterday';

  @override
  String get chatTitle => 'Chats';

  @override
  String get chatNoChatsYet => 'No chats yet';

  @override
  String get chatSectionDirect => 'Direct Chats';

  @override
  String get chatSectionGroup => 'Group Chats';

  @override
  String get chatSectionRoleBased => 'Role-Based Groups';

  @override
  String get chatNoMessagesYet => 'No messages yet';

  @override
  String get chatUnnamedDirect => 'Chat';

  @override
  String get chatUnnamedGroup => 'Group Chat';

  @override
  String get chatEditMessage => 'Edit Message';

  @override
  String get chatCopyMessage => 'Copy Message';

  @override
  String get chatPinToConversation => 'Pin to Conversation';

  @override
  String get chatDeleteMessage => 'Delete Message';

  @override
  String get chatCopiedToClipboard => 'Copied to clipboard';

  @override
  String get chatPendingDeleted => 'Pending message deleted locally';

  @override
  String get chatDeletedPermanently => 'Message deleted permanently';

  @override
  String get chatDeleteFailed => 'Delete failed';
}

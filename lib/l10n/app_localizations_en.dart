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
  String get tsCaseReference => 'Case Reference SN3846';

  @override
  String get tsTransportNumber => 'Transport #000000214';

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
}

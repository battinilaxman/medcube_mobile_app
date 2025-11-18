import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr')
  ];

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Please log in using the credentials you already created on the MedCube platform.'**
  String get loginSubtitle;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'Your email address'**
  String get emailHint;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Your password'**
  String get passwordHint;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// No description provided for @nextButton.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextButton;

  /// No description provided for @fpTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get fpTitle;

  /// No description provided for @fpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your registered email. We’ll send a verification code.'**
  String get fpSubtitle;

  /// No description provided for @fpEmailhint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get fpEmailhint;

  /// No description provided for @fpSendotp.
  ///
  /// In en, this message translates to:
  /// **'Send OTP'**
  String get fpSendotp;

  /// No description provided for @rpTitle.
  ///
  /// In en, this message translates to:
  /// **'Create New Password'**
  String get rpTitle;

  /// No description provided for @rpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter OTP sent to {email}'**
  String rpSubtitle(Object email);

  /// No description provided for @rpNewPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter new password'**
  String get rpNewPasswordHint;

  /// No description provided for @rpConfirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get rpConfirmPasswordHint;

  /// No description provided for @rpContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get rpContinue;

  /// No description provided for @homeWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome {name}!'**
  String homeWelcome(Object name);

  /// No description provided for @homeAcceptedTransport.
  ///
  /// In en, this message translates to:
  /// **'You have accepted a transport:'**
  String get homeAcceptedTransport;

  /// No description provided for @homeRequestedTransport.
  ///
  /// In en, this message translates to:
  /// **'You are requested for a transport:'**
  String get homeRequestedTransport;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navTransports.
  ///
  /// In en, this message translates to:
  /// **'Transports'**
  String get navTransports;

  /// No description provided for @navMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get navMessages;

  /// No description provided for @notificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationTitle;

  /// No description provided for @notificationEnable.
  ///
  /// In en, this message translates to:
  /// **'Please enable notifications on your phone.'**
  String get notificationEnable;

  /// No description provided for @notificationMessage.
  ///
  /// In en, this message translates to:
  /// **'This will allow you to see when you get new messages.'**
  String get notificationMessage;

  /// No description provided for @notificationNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get notificationNext;

  /// No description provided for @tsCaseReference.
  ///
  /// In en, this message translates to:
  /// **'Case Reference SN3846'**
  String get tsCaseReference;

  /// No description provided for @tsTransportNumber.
  ///
  /// In en, this message translates to:
  /// **'Transport #000000214'**
  String get tsTransportNumber;

  /// No description provided for @tsOverview.
  ///
  /// In en, this message translates to:
  /// **'Transport Overview'**
  String get tsOverview;

  /// No description provided for @tsMedicalInformation.
  ///
  /// In en, this message translates to:
  /// **'Medical Information'**
  String get tsMedicalInformation;

  /// No description provided for @tsRepatriationInformation.
  ///
  /// In en, this message translates to:
  /// **'Repatriation Information'**
  String get tsRepatriationInformation;

  /// No description provided for @tsTravelPlan.
  ///
  /// In en, this message translates to:
  /// **'Travel Plan'**
  String get tsTravelPlan;

  /// No description provided for @tsMissionTimeline.
  ///
  /// In en, this message translates to:
  /// **'Mission Timeline:'**
  String get tsMissionTimeline;

  /// No description provided for @tsInProgress.
  ///
  /// In en, this message translates to:
  /// **'IN PROGRESS (10%)'**
  String get tsInProgress;

  /// No description provided for @tsEscortFlying.
  ///
  /// In en, this message translates to:
  /// **'Escort flying to pickup city'**
  String get tsEscortFlying;

  /// No description provided for @tsUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get tsUpdate;

  /// No description provided for @tsEscort.
  ///
  /// In en, this message translates to:
  /// **'Escort'**
  String get tsEscort;

  /// No description provided for @tsEscortName.
  ///
  /// In en, this message translates to:
  /// **'John Connor (Escort Nurse)'**
  String get tsEscortName;

  /// No description provided for @tsPortableOxygen.
  ///
  /// In en, this message translates to:
  /// **'Portable oxygen'**
  String get tsPortableOxygen;

  /// No description provided for @tsEscortFlight.
  ///
  /// In en, this message translates to:
  /// **'Escort Flight'**
  String get tsEscortFlight;

  /// No description provided for @tsViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get tsViewDetails;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'fr': return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}

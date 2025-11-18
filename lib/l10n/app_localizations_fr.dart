// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get welcome => 'Bienvenue';

  @override
  String get loginSubtitle => 'Connectez-vous avec les informations que vous avez créées sur la plateforme MedCube.';

  @override
  String get emailHint => 'Votre adresse e-mail';

  @override
  String get passwordHint => 'Votre mot de passe';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get nextButton => 'Suivant';

  @override
  String get fpTitle => 'Mot de passe oublié ?';

  @override
  String get fpSubtitle => 'Entrez votre email enregistré. Nous vous enverrons un code de vérification.';

  @override
  String get fpEmailhint => 'Entrez votre email';

  @override
  String get fpSendotp => 'Envoyer le code';

  @override
  String get rpTitle => 'Créer un nouveau mot de passe';

  @override
  String rpSubtitle(Object email) {
    return 'Entrez le code envoyé à $email';
  }

  @override
  String get rpNewPasswordHint => 'Entrez le nouveau mot de passe';

  @override
  String get rpConfirmPasswordHint => 'Confirmez le mot de passe';

  @override
  String get rpContinue => 'Continuer';

  @override
  String homeWelcome(Object name) {
    return 'Bienvenue $name!';
  }

  @override
  String get homeAcceptedTransport => 'Vous avez accepté un transport :';

  @override
  String get homeRequestedTransport => 'Vous êtes demandé pour un transport :';

  @override
  String get navHome => 'Accueil';

  @override
  String get navTransports => 'Transports';

  @override
  String get navMessages => 'Messages';

  @override
  String get notificationTitle => 'Notifications';

  @override
  String get notificationEnable => 'Veuillez activer les notifications sur votre téléphone.';

  @override
  String get notificationMessage => 'Cela vous permettra de voir lorsque vous recevez de nouveaux messages.';

  @override
  String get notificationNext => 'Suivant';

  @override
  String get tsCaseReference => 'Référence du dossier SN3846';

  @override
  String get tsTransportNumber => 'Transport #000000214';

  @override
  String get tsOverview => 'Aperçu du transport';

  @override
  String get tsMedicalInformation => 'Informations médicales';

  @override
  String get tsRepatriationInformation => 'Informations de rapatriement';

  @override
  String get tsTravelPlan => 'Plan de voyage';

  @override
  String get tsMissionTimeline => 'Chronologie de mission :';

  @override
  String get tsInProgress => 'EN COURS (10%)';

  @override
  String get tsEscortFlying => 'L’escorte se rend en ville de prise en charge';

  @override
  String get tsUpdate => 'Mettre à jour';

  @override
  String get tsEscort => 'Escorte';

  @override
  String get tsEscortName => 'John Connor (Infirmier escorte)';

  @override
  String get tsPortableOxygen => 'Oxygène portable';

  @override
  String get tsEscortFlight => 'Vol de l’escorte';

  @override
  String get tsViewDetails => 'Voir les détails';
}

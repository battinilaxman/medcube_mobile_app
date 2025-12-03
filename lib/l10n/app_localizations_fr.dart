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
  String get tsCaseReference => 'Référence du dossier';

  @override
  String get tsTransportNumber => 'Transport';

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

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileGeneral => 'Général';

  @override
  String get profileEdit => 'Modifier le profil';

  @override
  String get profileLanguage => 'Langue';

  @override
  String get langEnglish => 'Anglais';

  @override
  String get langFrench => 'Français';

  @override
  String get profileNotifications => 'Notifications';

  @override
  String get profileApp => 'Application';

  @override
  String get profileAboutApp => 'À propos de l\'application';

  @override
  String get profileHelpSupport => 'Aide et support';

  @override
  String get profileLogout => 'Se déconnecter';

  @override
  String get profileLogoutConfirm => 'Êtes-vous sûr de vouloir vous déconnecter ?';

  @override
  String get cancel => 'Annuler';

  @override
  String get editProfileTitle => 'Modifier le profil';

  @override
  String get editFullName => 'Nom complet';

  @override
  String get editEmail => 'E-mail';

  @override
  String get editPhoneNumber => 'Numéro de téléphone';

  @override
  String get editSaveChanges => 'Enregistrer les modifications';

  @override
  String get editProfileSuccess => 'Profil mis à jour avec succès';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEmpty => 'Pas encore de notifications.';

  @override
  String get notificationsMarkAll => 'Tout marquer comme lu';

  @override
  String get notificationToday => 'Aujourd’hui';

  @override
  String get notificationYesterday => 'Hier';

  @override
  String get chatTitle => 'chatte';

  @override
  String get chatNoChatsYet => 'Pas encore de discussions';

  @override
  String get chatSectionDirect => 'Discussions directes';

  @override
  String get chatSectionGroup => 'Discussions de groupe';

  @override
  String get chatSectionRoleBased => 'Groupes par rôle';

  @override
  String get chatNoMessagesYet => 'Pas encore de messages';

  @override
  String get chatUnnamedDirect => 'Discussion';

  @override
  String get chatUnnamedGroup => 'Discussion de groupe';

  @override
  String get chatEditMessage => 'Modifier le message';

  @override
  String get chatCopyMessage => 'Copier le message';

  @override
  String get chatPinToConversation => 'Épingler à la conversation';

  @override
  String get chatDeleteMessage => 'Supprimer le message';

  @override
  String get chatCopiedToClipboard => 'Copié dans le presse-papiers';

  @override
  String get chatPendingDeleted => 'Message en attente supprimé localement';

  @override
  String get chatDeletedPermanently => 'Message supprimé définitivement';

  @override
  String get chatDeleteFailed => 'Échec de la suppression';
}

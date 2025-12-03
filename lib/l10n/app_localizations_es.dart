// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get welcome => 'Bienvenido';

  @override
  String get loginSubtitle => 'Inicia sesión usando las credenciales que creaste en la plataforma MedCube.';

  @override
  String get emailHint => 'Tu correo electrónico';

  @override
  String get passwordHint => 'Tu contraseña';

  @override
  String get forgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get nextButton => 'Siguiente';

  @override
  String get fpTitle => '¿Olvidaste tu contraseña?';

  @override
  String get fpSubtitle => 'Ingresa tu correo registrado. Te enviaremos un código de verificación.';

  @override
  String get fpEmailhint => 'Ingresa tu correo electrónico';

  @override
  String get fpSendotp => 'Enviar código';

  @override
  String get rpTitle => 'Crear nueva contraseña';

  @override
  String rpSubtitle(Object email) {
    return 'Ingresa el código enviado a $email';
  }

  @override
  String get rpNewPasswordHint => 'Ingresa la nueva contraseña';

  @override
  String get rpConfirmPasswordHint => 'Confirmar contraseña';

  @override
  String get rpContinue => 'Continuar';

  @override
  String homeWelcome(Object name) {
    return '¡Bienvenido $name!';
  }

  @override
  String get homeAcceptedTransport => 'Has aceptado un transporte:';

  @override
  String get homeRequestedTransport => 'Se te ha solicitado un transporte:';

  @override
  String get navHome => 'Inicio';

  @override
  String get navTransports => 'Transportes';

  @override
  String get navMessages => 'Mensajes';

  @override
  String get notificationTitle => 'Notificaciones';

  @override
  String get notificationEnable => 'Por favor habilita las notificaciones en tu teléfono.';

  @override
  String get notificationMessage => 'Esto te permitirá ver cuándo recibes nuevos mensajes.';

  @override
  String get notificationNext => 'Siguiente';

  @override
  String get tsCaseReference => 'Referencia del caso';

  @override
  String get tsTransportNumber => 'Transporte';

  @override
  String get tsOverview => 'Resumen del transporte';

  @override
  String get tsMedicalInformation => 'Información médica';

  @override
  String get tsRepatriationInformation => 'Información de repatriación';

  @override
  String get tsTravelPlan => 'Plan de viaje';

  @override
  String get tsMissionTimeline => 'Línea de tiempo de la misión:';

  @override
  String get tsInProgress => 'EN PROGRESO (10%)';

  @override
  String get tsEscortFlying => 'El escolta está volando hacia la ciudad de recogida';

  @override
  String get tsUpdate => 'Actualizar';

  @override
  String get tsEscort => 'Escolta';

  @override
  String get tsEscortName => 'John Connor (Enfermero escolta)';

  @override
  String get tsPortableOxygen => 'Oxígeno portátil';

  @override
  String get tsEscortFlight => 'Vuelo del escolta';

  @override
  String get tsViewDetails => 'Ver detalles';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get profileGeneral => 'General';

  @override
  String get profileEdit => 'Editar perfil';

  @override
  String get profileLanguage => 'Idioma';

  @override
  String get langEnglish => 'Inglés';

  @override
  String get langFrench => 'Francés';

  @override
  String get profileNotifications => 'Notificaciones';

  @override
  String get profileApp => 'Aplicación';

  @override
  String get profileAboutApp => 'Acerca de la aplicación';

  @override
  String get profileHelpSupport => 'Ayuda y soporte';

  @override
  String get profileLogout => 'Cerrar sesión';

  @override
  String get profileLogoutConfirm => '¿Estás seguro de que deseas cerrar sesión?';

  @override
  String get cancel => 'Cancelar';

  @override
  String get editProfileTitle => 'Editar perfil';

  @override
  String get editFullName => 'Nombre completo';

  @override
  String get editEmail => 'Correo electrónico';

  @override
  String get editPhoneNumber => 'Número de teléfono';

  @override
  String get editSaveChanges => 'Guardar cambios';

  @override
  String get editProfileSuccess => 'Perfil actualizado exitosamente';

  @override
  String get notificationsTitle => 'Notificaciones';

  @override
  String get notificationsEmpty => 'Aún no hay notificaciones.';

  @override
  String get notificationsMarkAll => 'Marcar todo como leído';

  @override
  String get notificationToday => 'Hoy';

  @override
  String get notificationYesterday => 'Ayer';

  @override
  String get chatTitle => 'Chats';

  @override
  String get chatNoChatsYet => 'Aún no hay chats';

  @override
  String get chatSectionDirect => 'Chats directos';

  @override
  String get chatSectionGroup => 'Chats grupales';

  @override
  String get chatSectionRoleBased => 'Grupos basados en roles';

  @override
  String get chatNoMessagesYet => 'Aún no hay mensajes';

  @override
  String get chatUnnamedDirect => 'Chat';

  @override
  String get chatUnnamedGroup => 'Chat grupal';

  @override
  String get chatEditMessage => 'Editar mensaje';

  @override
  String get chatCopyMessage => 'Copiar mensaje';

  @override
  String get chatPinToConversation => 'Fijar a la conversación';

  @override
  String get chatDeleteMessage => 'Eliminar mensaje';

  @override
  String get chatCopiedToClipboard => 'Copiado al portapapeles';

  @override
  String get chatPendingDeleted => 'Mensaje pendiente eliminado localmente';

  @override
  String get chatDeletedPermanently => 'Mensaje eliminado permanentemente';

  @override
  String get chatDeleteFailed => 'Error al eliminar';
}

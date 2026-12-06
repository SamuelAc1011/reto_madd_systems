import 'package:madd_models/madd_models.dart';

/// Eventos del formulario de hallazgo.
sealed class FindingDraftEvent {
  /// Crea un evento.
  const FindingDraftEvent();
}

/// Pide la ubicación actual del dispositivo.
final class FindingLocationRequested extends FindingDraftEvent {
  /// Crea el evento.
  const FindingLocationRequested();
}

/// Origen de la evidencia fotográfica.
enum FindingPhotoSource {
  /// Cámara.
  camera,

  /// Galería.
  gallery,
}

/// Pide una foto.
final class FindingPhotoRequested extends FindingDraftEvent {
  /// Crea el evento.
  const FindingPhotoRequested(this.source);

  /// Cámara o galería.
  final FindingPhotoSource source;
}

/// Relee permisos al volver a primer plano.
final class FindingAccessRefreshed extends FindingDraftEvent {
  /// Crea el evento.
  const FindingAccessRefreshed();
}

/// Arma el hallazgo para guardarlo.
final class FindingMaterializeRequested extends FindingDraftEvent {
  /// Crea el evento.
  const FindingMaterializeRequested({
    required this.phone,
    required this.character,
  });

  /// Celular dueño del registro.
  final String phone;

  /// Personaje del hallazgo.
  final Character character;
}

/// Abre los ajustes de la aplicación.
final class FindingAppSettingsRequested extends FindingDraftEvent {
  /// Crea el evento.
  const FindingAppSettingsRequested();
}

/// Abre los ajustes de ubicación del sistema.
final class FindingLocationSettingsRequested extends FindingDraftEvent {
  /// Crea el evento.
  const FindingLocationSettingsRequested();
}

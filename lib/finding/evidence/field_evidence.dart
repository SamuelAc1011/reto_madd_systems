import 'package:fpdart/fpdart.dart';

/// Lectura de ubicación y fotos del dispositivo.
abstract class FieldEvidence {
  /// Pide la ubicación actual, o explica por qué no se pudo.
  Future<Either<FieldFailure, GeoFix>> currentLocation();

  /// Lee el permiso y el servicio sin abrir un diálogo.
  Future<LocationAccess> peekLocation();

  /// Abre la cámara. Un rechazo del usuario es [FieldFailure.cancelled].
  Future<Either<FieldFailure, String>> takePhoto();

  /// Abre el selector de imágenes. Cancelar es [FieldFailure.cancelled].
  Future<Either<FieldFailure, String>> pickPhoto();

  /// Indica si la cámara ya está autorizada, sin pedir el permiso.
  Future<bool> cameraIsGranted();

  /// Lleva a los ajustes de la aplicación.
  Future<void> openAppSettings();

  /// Lleva a los ajustes de ubicación del sistema.
  Future<void> openLocationSettings();
}

/// Copia la evidencia al almacenamiento privado de la app.
abstract class EvidenceFiles {
  /// Copia la foto y devuelve la ruta durable.
  Future<String> copyIntoWorkspace({
    required String phone,
    required String findingId,
    required String sourcePath,
  });

  /// Borra la foto si todavía existe.
  Future<void> deleteIfPresent(String? path);
}

/// Coordenadas leídas del dispositivo.
class GeoFix {
  /// Crea el punto.
  const GeoFix({required this.latitude, required this.longitude});

  /// Latitud.
  final double latitude;

  /// Longitud.
  final double longitude;
}

/// Motivo por el que no hubo ubicación o foto.
enum FieldFailure {
  /// El investigador negó la ubicación.
  locationDenied,

  /// El sistema ya no vuelve a preguntar por la ubicación.
  locationPermanentlyDenied,

  /// El radio de ubicación está apagado.
  locationDisabled,

  /// El servicio no devolvió una posición.
  locationUnavailable,

  /// El investigador negó la cámara.
  cameraDenied,

  /// El sistema ya no vuelve a preguntar por la cámara.
  cameraPermanentlyDenied,

  /// No se pudo leer una imagen de la galería.
  galleryDenied,

  /// El sistema ya no vuelve a preguntar por las imágenes.
  galleryPermanentlyDenied,

  /// El investigador cerró la cámara o el selector.
  cancelled,
}

/// Estado del acceso a la ubicación, sin haber pedido un diálogo.
enum LocationAccess {
  /// Permiso concedido y servicio encendido.
  granted,

  /// Permiso todavía denegable.
  denied,

  /// Permiso bloqueado.
  permanentlyDenied,

  /// Servicio de ubicación apagado.
  disabled,
}

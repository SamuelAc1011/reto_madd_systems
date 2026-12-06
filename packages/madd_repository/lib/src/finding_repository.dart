import 'package:fpdart/fpdart.dart';
import 'package:madd_models/madd_models.dart';

/// Contrato del dispositivo para documentar un hallazgo.
///
/// La aplicación depende de esta abstracción. La implementación con los
/// plugins del teléfono se inyecta desde el punto de composición del paquete.
abstract class FindingRepository {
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

  /// Copia la foto y devuelve la ruta durable.
  Future<String> copyIntoWorkspace({
    required String phone,
    required String findingId,
    required String sourcePath,
  });

  /// Borra la foto si todavía existe.
  Future<void> deleteIfPresent(String? path);
}

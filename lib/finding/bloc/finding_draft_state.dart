import 'package:equatable/equatable.dart';
import 'package:reto_madd_systems/finding/model/finding.dart';

/// Paso de la ubicación dentro del formulario.
enum LocationStep {
  /// Todavía no se pide.
  idle,

  /// Hay una lectura en curso.
  loading,

  /// Hay coordenadas listas para guardar.
  ready,

  /// El permiso se negó.
  denied,

  /// El permiso está bloqueado.
  permanentlyDenied,

  /// El servicio está apagado.
  disabled,

  /// La lectura falló.
  unavailable,
}

/// Aviso de la foto, sin impedir guardar el hallazgo.
enum PhotoNotice {
  /// Sin aviso.
  none,

  /// El investigador canceló.
  cancelled,

  /// Falta el permiso de cámara.
  cameraDenied,

  /// La cámara está bloqueada.
  cameraBlocked,

  /// No se pudo leer la galería.
  galleryDenied,

  /// La galería está bloqueada.
  galleryBlocked,

  /// La copia local falló.
  storeFailed,
}

/// Borrador del hallazgo.
class FindingDraftState extends Equatable {
  /// Crea el borrador.
  const FindingDraftState({
    this.locationStep = LocationStep.idle,
    this.latitude,
    this.longitude,
    this.photoPath,
    this.photoNotice = PhotoNotice.none,
    this.locationRestored = false,
    this.saving = false,
    this.recorded,
  });

  /// Paso de la ubicación.
  final LocationStep locationStep;

  /// Latitud lista para guardar.
  final double? latitude;

  /// Longitud lista para guardar.
  final double? longitude;

  /// Ruta temporal de la foto elegida.
  final String? photoPath;

  /// Aviso de cámara o galería.
  final PhotoNotice photoNotice;

  /// El permiso volvió a estar disponible.
  final bool locationRestored;

  /// Se está copiando la evidencia.
  final bool saving;

  /// Hallazgo listo para persistir.
  final Finding? recorded;

  /// El servicio de ubicación está apagado o hay una lectura en curso.
  bool get locationActionEnabled =>
      locationStep != LocationStep.disabled &&
      locationStep != LocationStep.loading;

  /// Copia el borrador.
  FindingDraftState copyWith({
    LocationStep? locationStep,
    double? latitude,
    double? longitude,
    String? photoPath,
    PhotoNotice? photoNotice,
    bool? locationRestored,
    bool? saving,
    Finding? recorded,
    bool clearFix = false,
    bool clearNotice = false,
  }) {
    return FindingDraftState(
      locationStep: locationStep ?? this.locationStep,
      latitude: clearFix ? null : latitude ?? this.latitude,
      longitude: clearFix ? null : longitude ?? this.longitude,
      photoPath: photoPath ?? this.photoPath,
      photoNotice: clearNotice
          ? PhotoNotice.none
          : photoNotice ?? this.photoNotice,
      locationRestored:
          !clearNotice && (locationRestored ?? this.locationRestored),
      saving: saving ?? this.saving,
      recorded: recorded ?? this.recorded,
    );
  }

  @override
  List<Object?> get props => [
    locationStep,
    latitude,
    longitude,
    photoPath,
    photoNotice,
    locationRestored,
    saving,
    recorded,
  ];
}

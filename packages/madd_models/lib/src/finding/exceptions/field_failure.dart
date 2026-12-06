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

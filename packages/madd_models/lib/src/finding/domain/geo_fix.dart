/// Coordenadas leídas del dispositivo.
class GeoFix {
  /// Crea el punto.
  const GeoFix({required this.latitude, required this.longitude});

  /// Latitud.
  final double latitude;

  /// Longitud.
  final double longitude;
}

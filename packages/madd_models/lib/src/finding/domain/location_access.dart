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

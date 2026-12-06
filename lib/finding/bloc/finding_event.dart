import 'package:reto_madd_systems/finding/model/finding.dart';

/// Eventos de los hallazgos locales.
sealed class FindingEvent {
  /// Crea un evento.
  const FindingEvent();
}

/// Guarda un hallazgo en el celular activo.
final class FindingRecorded extends FindingEvent {
  /// Crea el evento.
  const FindingRecorded({required this.phone, required this.finding});

  /// Celular dueño del registro.
  final String phone;

  /// Hallazgo a conservar.
  final Finding finding;
}

/// Quita un hallazgo del celular activo.
final class FindingRemoved extends FindingEvent {
  /// Crea el evento.
  const FindingRemoved({required this.phone, required this.id});

  /// Celular dueño del registro.
  final String phone;

  /// Identificador local del hallazgo.
  final String id;
}

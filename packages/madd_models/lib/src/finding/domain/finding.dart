import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:madd_models/src/character/domain/character.dart';

part 'finding.freezed.dart';
part 'finding.g.dart';

/// Hallazgo de campo ligado a un personaje.
@freezed
abstract class Finding with _$Finding {
  /// Crea el hallazgo.
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true)
  const factory Finding({
    /// Identificador local.
    required String id,

    /// Personaje al que pertenece el hallazgo.
    required Character character,

    /// Latitud del dispositivo en el momento del registro.
    required double latitude,

    /// Longitud del dispositivo en el momento del registro.
    required double longitude,

    /// Momento en que se guardó.
    required DateTime recordedAt,

    /// Ruta de la foto copiada al directorio de la app.
    String? photoPath,
  }) = _Finding;

  /// Restaura el hallazgo desde disco.
  factory Finding.fromJson(Map<String, dynamic> json) =>
      _$FindingFromJson(json);
}

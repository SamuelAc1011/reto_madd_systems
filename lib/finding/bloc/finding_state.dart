import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:reto_madd_systems/finding/model/finding.dart';

part 'finding_state.freezed.dart';
part 'finding_state.g.dart';

/// Hallazgos separados por celular.
@freezed
abstract class FindingState with _$FindingState {
  /// Crea el estado.
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true)
  const factory FindingState({
    /// Hallazgos, con el celular como llave.
    @Default(<String, List<Finding>>{})
    Map<String, List<Finding>> findingsByPhone,
  }) = _FindingState;

  /// Restaura los hallazgos desde disco.
  factory FindingState.fromJson(Map<String, dynamic> json) =>
      _$FindingStateFromJson(json);
}

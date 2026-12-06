import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:reto_madd_systems/finding/bloc/finding_event.dart';
import 'package:reto_madd_systems/finding/bloc/finding_state.dart';

/// Hallazgos que cada investigador documentó en este dispositivo.
class FindingBloc extends HydratedBloc<FindingEvent, FindingState> {
  /// Empieza vacío hasta leer el almacén local.
  FindingBloc() : super(const FindingState()) {
    on<FindingRecorded>(_onRecorded);
    on<FindingRemoved>(_onRemoved);
  }

  void _onRecorded(FindingRecorded event, Emitter<FindingState> emit) {
    final current = [...?state.findingsByPhone[event.phone]]
      ..insert(0, event.finding);
    emit(
      state.copyWith(
        findingsByPhone: {...state.findingsByPhone, event.phone: current},
      ),
    );
  }

  void _onRemoved(FindingRemoved event, Emitter<FindingState> emit) {
    final current = [...?state.findingsByPhone[event.phone]]
      ..removeWhere((item) => item.id == event.id);
    emit(
      state.copyWith(
        findingsByPhone: {...state.findingsByPhone, event.phone: current},
      ),
    );
  }

  @override
  FindingState? fromJson(Map<String, dynamic> json) {
    try {
      return FindingState.fromJson(json);
    } on Object {
      return null;
    }
  }

  @override
  Map<String, dynamic>? toJson(FindingState state) => state.toJson();
}

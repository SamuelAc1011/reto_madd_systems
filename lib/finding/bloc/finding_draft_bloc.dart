import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reto_madd_systems/finding/bloc/finding_draft_event.dart';
import 'package:reto_madd_systems/finding/bloc/finding_draft_state.dart';
import 'package:reto_madd_systems/finding/evidence/field_evidence.dart';
import 'package:reto_madd_systems/finding/model/finding.dart';

/// Prepara un hallazgo antes de persistirlo.
class FindingDraftBloc extends Bloc<FindingDraftEvent, FindingDraftState> {
  /// Empieza sin ubicación ni foto.
  FindingDraftBloc({required this._evidence, required this._files})
    : super(const FindingDraftState()) {
    on<FindingLocationRequested>(_onLocation, transformer: droppable());
    on<FindingPhotoRequested>(_onPhoto, transformer: droppable());
    on<FindingAccessRefreshed>(_onRefresh, transformer: droppable());
    on<FindingMaterializeRequested>(_onMaterialize, transformer: droppable());
    on<FindingAppSettingsRequested>(_onAppSettings, transformer: droppable());
    on<FindingLocationSettingsRequested>(
      _onLocationSettings,
      transformer: droppable(),
    );
  }

  final FieldEvidence _evidence;
  final EvidenceFiles _files;

  Future<void> _onLocation(
    FindingLocationRequested event,
    Emitter<FindingDraftState> emit,
  ) async {
    if (!state.locationActionEnabled) return;

    final access = await _evidence.peekLocation();
    if (access == LocationAccess.disabled) {
      emit(state.copyWith(locationStep: LocationStep.disabled, clearFix: true));
      return;
    }

    emit(state.copyWith(locationStep: LocationStep.loading, clearNotice: true));
    final result = await _evidence.currentLocation();
    result.fold(
      (failure) => emit(
        state.copyWith(
          locationStep: switch (failure) {
            FieldFailure.locationPermanentlyDenied =>
              LocationStep.permanentlyDenied,
            FieldFailure.locationDisabled => LocationStep.disabled,
            FieldFailure.locationDenied => LocationStep.denied,
            _ => LocationStep.unavailable,
          },
          clearFix: true,
        ),
      ),
      (fix) => emit(
        state.copyWith(
          locationStep: LocationStep.ready,
          latitude: fix.latitude,
          longitude: fix.longitude,
        ),
      ),
    );
  }

  Future<void> _onPhoto(
    FindingPhotoRequested event,
    Emitter<FindingDraftState> emit,
  ) async {
    final result = await switch (event.source) {
      FindingPhotoSource.camera => _evidence.takePhoto(),
      FindingPhotoSource.gallery => _evidence.pickPhoto(),
    };
    result.fold(
      (failure) => emit(state.copyWith(photoNotice: _noticeFor(failure))),
      (path) =>
          emit(state.copyWith(photoPath: path, photoNotice: PhotoNotice.none)),
    );
  }

  Future<void> _onRefresh(
    FindingAccessRefreshed event,
    Emitter<FindingDraftState> emit,
  ) async {
    if (state.locationStep == LocationStep.loading) return;
    final access = await _evidence.peekLocation();
    final cameraGranted = await _evidence.cameraIsGranted();
    var next = state;
    if (_locationIsBlocked(state.locationStep)) {
      next = next.copyWith(
        locationStep: switch (access) {
          LocationAccess.granted => LocationStep.idle,
          LocationAccess.disabled => LocationStep.disabled,
          LocationAccess.permanentlyDenied => LocationStep.permanentlyDenied,
          LocationAccess.denied => LocationStep.denied,
        },
        locationRestored: access == LocationAccess.granted,
      );
    }
    if (_cameraNotice(state.photoNotice) && cameraGranted) {
      next = next.copyWith(photoNotice: PhotoNotice.none);
    }
    if (next != state) emit(next);
  }

  Future<void> _onMaterialize(
    FindingMaterializeRequested event,
    Emitter<FindingDraftState> emit,
  ) async {
    final latitude = state.latitude;
    final longitude = state.longitude;
    if (state.locationStep != LocationStep.ready ||
        latitude == null ||
        longitude == null ||
        state.saving) {
      return;
    }
    emit(state.copyWith(saving: true));
    final id = '${event.character.id}-${DateTime.now().microsecondsSinceEpoch}';
    String? stored;
    final source = state.photoPath;
    if (source != null) {
      try {
        stored = await _files.copyIntoWorkspace(
          phone: event.phone,
          findingId: id,
          sourcePath: source,
        );
      } on Object {
        emit(
          state.copyWith(saving: false, photoNotice: PhotoNotice.storeFailed),
        );
        return;
      }
    }
    emit(
      state.copyWith(
        saving: false,
        recorded: Finding(
          id: id,
          character: event.character,
          latitude: latitude,
          longitude: longitude,
          recordedAt: DateTime.now(),
          photoPath: stored,
        ),
      ),
    );
  }

  Future<void> _onAppSettings(
    FindingAppSettingsRequested event,
    Emitter<FindingDraftState> emit,
  ) {
    return _evidence.openAppSettings();
  }

  Future<void> _onLocationSettings(
    FindingLocationSettingsRequested event,
    Emitter<FindingDraftState> emit,
  ) {
    return _evidence.openLocationSettings();
  }
}

PhotoNotice _noticeFor(FieldFailure failure) {
  return switch (failure) {
    FieldFailure.cancelled => PhotoNotice.cancelled,
    FieldFailure.cameraPermanentlyDenied => PhotoNotice.cameraBlocked,
    FieldFailure.cameraDenied => PhotoNotice.cameraDenied,
    FieldFailure.galleryPermanentlyDenied => PhotoNotice.galleryBlocked,
    FieldFailure.galleryDenied => PhotoNotice.galleryDenied,
    _ => PhotoNotice.galleryDenied,
  };
}

bool _locationIsBlocked(LocationStep step) {
  return step == LocationStep.denied ||
      step == LocationStep.permanentlyDenied ||
      step == LocationStep.disabled ||
      step == LocationStep.unavailable;
}

bool _cameraNotice(PhotoNotice notice) {
  return notice == PhotoNotice.cameraDenied ||
      notice == PhotoNotice.cameraBlocked;
}

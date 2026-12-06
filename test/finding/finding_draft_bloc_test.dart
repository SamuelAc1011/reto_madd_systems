import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:madd_models/madd_models.dart';
import 'package:reto_madd_systems/finding/bloc/finding_draft_bloc.dart';
import 'package:reto_madd_systems/finding/bloc/finding_draft_event.dart';
import 'package:reto_madd_systems/finding/bloc/finding_draft_state.dart';
import 'package:reto_madd_systems/finding/evidence/field_evidence.dart';

void main() {
  const rick = Character(
    id: 1,
    name: 'Rick Sanchez',
    status: 'Alive',
    species: 'Human',
    gender: 'Male',
    image: 'https://example.com/rick.jpeg',
    originName: 'Earth',
    locationName: 'Citadel',
  );

  blocTest<FindingDraftBloc, FindingDraftState>(
    'explains a denied location and does not keep coordinates',
    build: () => FindingDraftBloc(
      evidence: _FakeEvidence(locationFailure: FieldFailure.locationDenied),
      files: _MemoryFiles(),
    ),
    act: (bloc) => bloc.add(const FindingLocationRequested()),
    expect: () => const [
      FindingDraftState(locationStep: LocationStep.loading),
      FindingDraftState(locationStep: LocationStep.denied),
    ],
  );

  late _FakeEvidence disabledEvidence;

  blocTest<FindingDraftBloc, FindingDraftState>(
    'disables location without opening a device prompt when it is off',
    build: () {
      disabledEvidence = _FakeEvidence(access: LocationAccess.disabled);
      return FindingDraftBloc(
        evidence: disabledEvidence,
        files: _MemoryFiles(),
      );
    },
    act: (bloc) => bloc.add(const FindingLocationRequested()),
    expect: () => const [
      FindingDraftState(locationStep: LocationStep.disabled),
    ],
    verify: (_) => expect(disabledEvidence.locationCalls, 0),
  );

  blocTest<FindingDraftBloc, FindingDraftState>(
    'ignores another location request while the service stays off',
    build: () => FindingDraftBloc(
      evidence: _FakeEvidence(access: LocationAccess.disabled),
      files: _MemoryFiles(),
    ),
    seed: () => const FindingDraftState(locationStep: LocationStep.disabled),
    act: (bloc) => bloc.add(const FindingLocationRequested()),
    expect: () => const <FindingDraftState>[],
  );

  blocTest<FindingDraftBloc, FindingDraftState>(
    'keeps the form open when the camera is cancelled',
    build: () => FindingDraftBloc(
      evidence: _FakeEvidence(photoFailure: FieldFailure.cancelled),
      files: _MemoryFiles(),
    ),
    act: (bloc) =>
        bloc.add(const FindingPhotoRequested(FindingPhotoSource.camera)),
    expect: () => const [FindingDraftState(photoNotice: PhotoNotice.cancelled)],
  );

  blocTest<FindingDraftBloc, FindingDraftState>(
    'clears a blocked camera once access is granted again',
    build: () => FindingDraftBloc(
      evidence: _FakeEvidence(cameraGranted: true),
      files: _MemoryFiles(),
    ),
    seed: () => const FindingDraftState(photoNotice: PhotoNotice.cameraDenied),
    act: (bloc) => bloc.add(const FindingAccessRefreshed()),
    expect: () => const [FindingDraftState()],
  );

  blocTest<FindingDraftBloc, FindingDraftState>(
    'enables location again once the service is back',
    build: () => FindingDraftBloc(
      evidence: _FakeEvidence(access: LocationAccess.granted),
      files: _MemoryFiles(),
    ),
    seed: () => const FindingDraftState(locationStep: LocationStep.disabled),
    act: (bloc) => bloc.add(const FindingAccessRefreshed()),
    expect: () => const [FindingDraftState(locationRestored: true)],
    verify: (bloc) => expect(bloc.state.locationActionEnabled, isTrue),
  );

  test('drops a second location request while the first is running', () async {
    final gate = Completer<void>();
    final evidence = _FakeEvidence(
      hold: gate.future,
      locationFailure: FieldFailure.locationDenied,
    );
    final bloc = FindingDraftBloc(evidence: evidence, files: _MemoryFiles());
    addTearDown(() async {
      if (!gate.isCompleted) gate.complete();
      await bloc.close();
    });

    bloc.add(const FindingLocationRequested());
    await bloc.stream.firstWhere(
      (state) => state.locationStep == LocationStep.loading,
    );
    bloc.add(const FindingLocationRequested());
    await Future<void>.delayed(Duration.zero);
    expect(evidence.locationCalls, 1);

    gate.complete();
    await bloc.stream.firstWhere(
      (state) => state.locationStep == LocationStep.denied,
    );
    expect(evidence.locationCalls, 1);
  });

  blocTest<FindingDraftBloc, FindingDraftState>(
    'does not build a finding without a location',
    build: () =>
        FindingDraftBloc(evidence: _FakeEvidence(), files: _MemoryFiles()),
    act: (bloc) => bloc.add(
      const FindingMaterializeRequested(phone: '5511111111', character: rick),
    ),
    expect: () => const <FindingDraftState>[],
  );

  test('builds a finding and copies the photo into the workspace', () async {
    final files = _MemoryFiles();
    final bloc = FindingDraftBloc(evidence: _FakeEvidence(), files: files);
    addTearDown(bloc.close);
    bloc.add(const FindingLocationRequested());
    await bloc.stream.firstWhere(
      (state) => state.locationStep == LocationStep.ready,
    );
    bloc.add(const FindingPhotoRequested(FindingPhotoSource.camera));
    await bloc.stream.firstWhere((state) => state.photoPath != null);
    bloc.add(
      const FindingMaterializeRequested(phone: '5511111111', character: rick),
    );
    final finding = await bloc.stream
        .map((state) => state.recorded)
        .firstWhere((recorded) => recorded != null);
    expect(finding?.latitude, 25.6866);
    expect(finding?.longitude, -100.3161);
    expect(finding?.photoPath, '5511111111/${finding?.id}');
    expect(finding?.character.name, 'Rick Sanchez');
    expect(files.copied, finding?.photoPath);
  });

  test('keeps the draft when the photo cannot be stored', () async {
    final bloc = FindingDraftBloc(
      evidence: _FakeEvidence(),
      files: _MemoryFiles()..fail = true,
    );
    addTearDown(bloc.close);
    bloc.add(const FindingLocationRequested());
    await bloc.stream.firstWhere(
      (state) => state.locationStep == LocationStep.ready,
    );
    bloc.add(const FindingPhotoRequested(FindingPhotoSource.camera));
    await bloc.stream.firstWhere((state) => state.photoPath != null);
    bloc.add(
      const FindingMaterializeRequested(phone: '5511111111', character: rick),
    );
    await bloc.stream.firstWhere(
      (state) => state.photoNotice == PhotoNotice.storeFailed,
    );
    expect(bloc.state.recorded, isNull);
    expect(bloc.state.latitude, 25.6866);
  });
}

class _FakeEvidence implements FieldEvidence {
  _FakeEvidence({
    this.locationFailure,
    this.photoFailure,
    this.access = LocationAccess.denied,
    this.cameraGranted = false,
    this.hold,
  });

  final FieldFailure? locationFailure;
  final FieldFailure? photoFailure;
  final LocationAccess access;
  final bool cameraGranted;
  final Future<void>? hold;
  int locationCalls = 0;

  @override
  Future<bool> cameraIsGranted() async => cameraGranted;

  @override
  Future<Either<FieldFailure, GeoFix>> currentLocation() async {
    locationCalls++;
    final pending = hold;
    if (pending != null) await pending;
    final failure = locationFailure;
    if (failure != null) return Left(failure);
    return const Right(GeoFix(latitude: 25.6866, longitude: -100.3161));
  }

  @override
  Future<void> openAppSettings() async {}

  @override
  Future<void> openLocationSettings() async {}

  @override
  Future<LocationAccess> peekLocation() async => access;

  @override
  Future<Either<FieldFailure, String>> pickPhoto() => _photo();

  @override
  Future<Either<FieldFailure, String>> takePhoto() => _photo();

  Future<Either<FieldFailure, String>> _photo() async {
    final failure = photoFailure;
    if (failure != null) return Left(failure);
    return const Right('/tmp/evidence.jpg');
  }
}

class _MemoryFiles implements EvidenceFiles {
  bool fail = false;
  String? copied;

  @override
  Future<String> copyIntoWorkspace({
    required String phone,
    required String findingId,
    required String sourcePath,
  }) async {
    if (fail) throw StateError('disk');
    copied = '$phone/$findingId';
    return copied!;
  }

  @override
  Future<void> deleteIfPresent(String? path) async {}
}

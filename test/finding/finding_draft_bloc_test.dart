import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:madd_models/madd_models.dart';
import 'package:madd_repository/madd_repository.dart';
import 'package:reto_madd_systems/finding/bloc/finding_draft_bloc.dart';
import 'package:reto_madd_systems/finding/bloc/finding_draft_event.dart';
import 'package:reto_madd_systems/finding/bloc/finding_draft_state.dart';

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
      repository: _FakeRepository(locationFailure: FieldFailure.locationDenied),
    ),
    act: (bloc) => bloc.add(const FindingLocationRequested()),
    expect: () => const [
      FindingDraftState(locationStep: LocationStep.loading),
      FindingDraftState(locationStep: LocationStep.denied),
    ],
  );

  late _FakeRepository disabledEvidence;

  blocTest<FindingDraftBloc, FindingDraftState>(
    'disables location without opening a device prompt when it is off',
    build: () {
      disabledEvidence = _FakeRepository(access: LocationAccess.disabled);
      return FindingDraftBloc(repository: disabledEvidence);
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
      repository: _FakeRepository(access: LocationAccess.disabled),
    ),
    seed: () => const FindingDraftState(locationStep: LocationStep.disabled),
    act: (bloc) => bloc.add(const FindingLocationRequested()),
    expect: () => const <FindingDraftState>[],
  );

  blocTest<FindingDraftBloc, FindingDraftState>(
    'keeps the form open when the camera is cancelled',
    build: () => FindingDraftBloc(
      repository: _FakeRepository(photoFailure: FieldFailure.cancelled),
    ),
    act: (bloc) =>
        bloc.add(const FindingPhotoRequested(FindingPhotoSource.camera)),
    expect: () => const [FindingDraftState(photoNotice: PhotoNotice.cancelled)],
  );

  blocTest<FindingDraftBloc, FindingDraftState>(
    'clears a blocked camera once access is granted again',
    build: () =>
        FindingDraftBloc(repository: _FakeRepository(cameraGranted: true)),
    seed: () => const FindingDraftState(photoNotice: PhotoNotice.cameraDenied),
    act: (bloc) => bloc.add(const FindingAccessRefreshed()),
    expect: () => const [FindingDraftState()],
  );

  blocTest<FindingDraftBloc, FindingDraftState>(
    'enables location again once the service is back',
    build: () => FindingDraftBloc(
      repository: _FakeRepository(access: LocationAccess.granted),
    ),
    seed: () => const FindingDraftState(locationStep: LocationStep.disabled),
    act: (bloc) => bloc.add(const FindingAccessRefreshed()),
    expect: () => const [FindingDraftState(locationRestored: true)],
    verify: (bloc) => expect(bloc.state.locationActionEnabled, isTrue),
  );

  test('drops a second location request while the first is running', () async {
    final gate = Completer<void>();
    final evidence = _FakeRepository(
      hold: gate.future,
      locationFailure: FieldFailure.locationDenied,
    );
    final bloc = FindingDraftBloc(repository: evidence);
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
    build: () => FindingDraftBloc(repository: _FakeRepository()),
    act: (bloc) => bloc.add(
      const FindingMaterializeRequested(phone: '5511111111', character: rick),
    ),
    expect: () => const <FindingDraftState>[],
  );

  test('builds a finding and copies the photo into the workspace', () async {
    final repository = _FakeRepository();
    final bloc = FindingDraftBloc(repository: repository);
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
    expect(repository.copied, finding?.photoPath);
  });

  test('keeps the draft when the photo cannot be stored', () async {
    final bloc = FindingDraftBloc(repository: _FakeRepository()..fail = true);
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

class _FakeRepository implements FindingRepository {
  _FakeRepository({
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
  bool fail = false;
  String? copied;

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

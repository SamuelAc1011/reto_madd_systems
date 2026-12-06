import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:madd_models/madd_models.dart';
import 'package:reto_madd_systems/finding/bloc/finding_bloc.dart';
import 'package:reto_madd_systems/finding/bloc/finding_event.dart';
import 'package:reto_madd_systems/finding/bloc/finding_state.dart';
import 'package:reto_madd_systems/finding/model/finding.dart';

import '../helpers/memory_storage.dart';

void main() {
  setUp(() {
    HydratedBloc.storage = MemoryStorage();
  });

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
  final rickFinding = Finding(
    id: '1',
    character: rick,
    latitude: 25.6,
    longitude: -100.3,
    recordedAt: DateTime.utc(2026, 12, 5, 18),
    photoPath: '/findings/5511111111/1.jpg',
  );
  final mortyFinding = Finding(
    id: '2',
    character: rick.copyWith(id: 2, name: 'Morty Smith'),
    latitude: 19.4,
    longitude: -99.1,
    recordedAt: DateTime.utc(2026, 12, 5, 19),
  );

  blocTest<FindingBloc, FindingState>(
    'keeps findings from two phones apart',
    build: FindingBloc.new,
    act: (bloc) {
      bloc
        ..add(FindingRecorded(phone: '5511111111', finding: rickFinding))
        ..add(FindingRecorded(phone: '5522222222', finding: mortyFinding));
    },
    verify: (bloc) {
      expect(bloc.state.findingsByPhone['5511111111'], [rickFinding]);
      expect(bloc.state.findingsByPhone['5522222222'], [mortyFinding]);
    },
  );

  test('restores findings from the local snapshot', () {
    final bloc = FindingBloc();
    final state = FindingState(
      findingsByPhone: {
        '5511111111': [rickFinding],
      },
    );
    final restored = bloc.fromJson(bloc.toJson(state)!);
    expect(restored, state);
  });
}

// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i8;
import 'package:madd_models/madd_models.dart' as _i9;
import 'package:material_ui/material_ui.dart' as _i10;
import 'package:reto_madd_systems/character/screen/character_detail_screen.dart'
    as _i1;
import 'package:reto_madd_systems/explorer/screen/explorer_screen.dart' as _i2;
import 'package:reto_madd_systems/finding/model/finding.dart' as _i11;
import 'package:reto_madd_systems/finding/screen/finding_detail_screen.dart'
    as _i3;
import 'package:reto_madd_systems/finding/screen/finding_record_screen.dart'
    as _i4;
import 'package:reto_madd_systems/session/screen/gate_screen.dart' as _i5;
import 'package:reto_madd_systems/session/screen/phone_screen.dart' as _i6;
import 'package:reto_madd_systems/session/screen/verify_screen.dart' as _i7;

/// generated route for
/// [_i1.CharacterDetailScreen]
class CharacterDetailRoute extends _i8.PageRouteInfo<CharacterDetailRouteArgs> {
  CharacterDetailRoute({
    required _i9.Character character,
    _i10.Key? key,
    List<_i8.PageRouteInfo>? children,
  }) : super(
         CharacterDetailRoute.name,
         args: CharacterDetailRouteArgs(character: character, key: key),
         initialChildren: children,
       );

  static const String name = 'CharacterDetailRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CharacterDetailRouteArgs>();
      return _i1.CharacterDetailScreen(
        character: args.character,
        key: args.key,
      );
    },
  );
}

class CharacterDetailRouteArgs {
  const CharacterDetailRouteArgs({required this.character, this.key});

  final _i9.Character character;

  final _i10.Key? key;

  @override
  String toString() {
    return 'CharacterDetailRouteArgs{character: $character, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CharacterDetailRouteArgs) return false;
    return character == other.character && key == other.key;
  }

  @override
  int get hashCode => character.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i2.ExplorerScreen]
class ExplorerRoute extends _i8.PageRouteInfo<void> {
  const ExplorerRoute({List<_i8.PageRouteInfo>? children})
    : super(ExplorerRoute.name, initialChildren: children);

  static const String name = 'ExplorerRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i2.ExplorerScreen();
    },
  );
}

/// generated route for
/// [_i3.FindingDetailScreen]
class FindingDetailRoute extends _i8.PageRouteInfo<FindingDetailRouteArgs> {
  FindingDetailRoute({
    required _i11.Finding finding,
    _i10.Key? key,
    List<_i8.PageRouteInfo>? children,
  }) : super(
         FindingDetailRoute.name,
         args: FindingDetailRouteArgs(finding: finding, key: key),
         initialChildren: children,
       );

  static const String name = 'FindingDetailRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FindingDetailRouteArgs>();
      return _i3.FindingDetailScreen(finding: args.finding, key: args.key);
    },
  );
}

class FindingDetailRouteArgs {
  const FindingDetailRouteArgs({required this.finding, this.key});

  final _i11.Finding finding;

  final _i10.Key? key;

  @override
  String toString() {
    return 'FindingDetailRouteArgs{finding: $finding, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! FindingDetailRouteArgs) return false;
    return finding == other.finding && key == other.key;
  }

  @override
  int get hashCode => finding.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i4.FindingRecordScreen]
class FindingRecordRoute extends _i8.PageRouteInfo<FindingRecordRouteArgs> {
  FindingRecordRoute({
    required _i9.Character character,
    _i10.Key? key,
    List<_i8.PageRouteInfo>? children,
  }) : super(
         FindingRecordRoute.name,
         args: FindingRecordRouteArgs(character: character, key: key),
         initialChildren: children,
       );

  static const String name = 'FindingRecordRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FindingRecordRouteArgs>();
      return _i4.FindingRecordScreen(character: args.character, key: args.key);
    },
  );
}

class FindingRecordRouteArgs {
  const FindingRecordRouteArgs({required this.character, this.key});

  final _i9.Character character;

  final _i10.Key? key;

  @override
  String toString() {
    return 'FindingRecordRouteArgs{character: $character, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! FindingRecordRouteArgs) return false;
    return character == other.character && key == other.key;
  }

  @override
  int get hashCode => character.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i5.GateScreen]
class GateRoute extends _i8.PageRouteInfo<void> {
  const GateRoute({List<_i8.PageRouteInfo>? children})
    : super(GateRoute.name, initialChildren: children);

  static const String name = 'GateRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i5.GateScreen();
    },
  );
}

/// generated route for
/// [_i6.PhoneScreen]
class PhoneRoute extends _i8.PageRouteInfo<void> {
  const PhoneRoute({List<_i8.PageRouteInfo>? children})
    : super(PhoneRoute.name, initialChildren: children);

  static const String name = 'PhoneRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i6.PhoneScreen();
    },
  );
}

/// generated route for
/// [_i7.VerifyScreen]
class VerifyRoute extends _i8.PageRouteInfo<VerifyRouteArgs> {
  VerifyRoute({
    required String phone,
    _i10.Key? key,
    List<_i8.PageRouteInfo>? children,
  }) : super(
         VerifyRoute.name,
         args: VerifyRouteArgs(phone: phone, key: key),
         initialChildren: children,
       );

  static const String name = 'VerifyRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<VerifyRouteArgs>();
      return _i7.VerifyScreen(phone: args.phone, key: args.key);
    },
  );
}

class VerifyRouteArgs {
  const VerifyRouteArgs({required this.phone, this.key});

  final String phone;

  final _i10.Key? key;

  @override
  String toString() {
    return 'VerifyRouteArgs{phone: $phone, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! VerifyRouteArgs) return false;
    return phone == other.phone && key == other.key;
  }

  @override
  int get hashCode => phone.hashCode ^ key.hashCode;
}

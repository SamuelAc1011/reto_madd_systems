// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'finding_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FindingState _$FindingStateFromJson(Map<String, dynamic> json) =>
    _FindingState(
      findingsByPhone:
          (json['findingsByPhone'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
              k,
              (e as List<dynamic>)
                  .map((e) => Finding.fromJson(e as Map<String, dynamic>))
                  .toList(),
            ),
          ) ??
          const <String, List<Finding>>{},
    );

Map<String, dynamic> _$FindingStateToJson(_FindingState instance) =>
    <String, dynamic>{
      'findingsByPhone': instance.findingsByPhone.map(
        (k, e) => MapEntry(k, e.map((e) => e.toJson()).toList()),
      ),
    };

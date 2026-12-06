// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'finding.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Finding _$FindingFromJson(Map<String, dynamic> json) => _Finding(
  id: json['id'] as String,
  character: Character.fromJson(json['character'] as Map<String, dynamic>),
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  recordedAt: DateTime.parse(json['recordedAt'] as String),
  photoPath: json['photoPath'] as String?,
);

Map<String, dynamic> _$FindingToJson(_Finding instance) => <String, dynamic>{
  'id': instance.id,
  'character': instance.character.toJson(),
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'recordedAt': instance.recordedAt.toIso8601String(),
  'photoPath': instance.photoPath,
};

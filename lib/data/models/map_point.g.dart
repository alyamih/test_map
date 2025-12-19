// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'map_point.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MapPointImpl _$$MapPointImplFromJson(Map<String, dynamic> json) =>
    _$MapPointImpl(
      id: json['id'] as String,
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      type: $enumDecode(_$PointTypeEnumMap, json['type']),
      title: json['title'] as String?,
      userId: json['userId'] as String?,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$$MapPointImplToJson(_$MapPointImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'lat': instance.lat,
      'lng': instance.lng,
      'type': _$PointTypeEnumMap[instance.type]!,
      'title': instance.title,
      'userId': instance.userId,
      'description': instance.description,
    };

const _$PointTypeEnumMap = {
  PointType.toilet: 'toilet',
  PointType.wifi: 'wifi',
  PointType.atm: 'atm',
};

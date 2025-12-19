// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'map_point.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MapPoint _$MapPointFromJson(Map<String, dynamic> json) {
  return _MapPoint.fromJson(json);
}

/// @nodoc
mixin _$MapPoint {
  String get id => throw _privateConstructorUsedError;
  double get lat => throw _privateConstructorUsedError;
  double get lng => throw _privateConstructorUsedError;
  PointType get type => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MapPointCopyWith<MapPoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MapPointCopyWith<$Res> {
  factory $MapPointCopyWith(MapPoint value, $Res Function(MapPoint) then) =
      _$MapPointCopyWithImpl<$Res, MapPoint>;
  @useResult
  $Res call(
      {String id,
      double lat,
      double lng,
      PointType type,
      String? title,
      String? userId,
      String? description});
}

/// @nodoc
class _$MapPointCopyWithImpl<$Res, $Val extends MapPoint>
    implements $MapPointCopyWith<$Res> {
  _$MapPointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? lat = null,
    Object? lng = null,
    Object? type = null,
    Object? title = freezed,
    Object? userId = freezed,
    Object? description = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      lat: null == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double,
      lng: null == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as PointType,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MapPointImplCopyWith<$Res>
    implements $MapPointCopyWith<$Res> {
  factory _$$MapPointImplCopyWith(
          _$MapPointImpl value, $Res Function(_$MapPointImpl) then) =
      __$$MapPointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      double lat,
      double lng,
      PointType type,
      String? title,
      String? userId,
      String? description});
}

/// @nodoc
class __$$MapPointImplCopyWithImpl<$Res>
    extends _$MapPointCopyWithImpl<$Res, _$MapPointImpl>
    implements _$$MapPointImplCopyWith<$Res> {
  __$$MapPointImplCopyWithImpl(
      _$MapPointImpl _value, $Res Function(_$MapPointImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? lat = null,
    Object? lng = null,
    Object? type = null,
    Object? title = freezed,
    Object? userId = freezed,
    Object? description = freezed,
  }) {
    return _then(_$MapPointImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      lat: null == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double,
      lng: null == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as PointType,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MapPointImpl extends _MapPoint {
  const _$MapPointImpl(
      {required this.id,
      required this.lat,
      required this.lng,
      required this.type,
      this.title,
      this.userId,
      this.description})
      : super._();

  factory _$MapPointImpl.fromJson(Map<String, dynamic> json) =>
      _$$MapPointImplFromJson(json);

  @override
  final String id;
  @override
  final double lat;
  @override
  final double lng;
  @override
  final PointType type;
  @override
  final String? title;
  @override
  final String? userId;
  @override
  final String? description;

  @override
  String toString() {
    return 'MapPoint(id: $id, lat: $lat, lng: $lng, type: $type, title: $title, userId: $userId, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MapPointImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.lng, lng) || other.lng == lng) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, lat, lng, type, title, userId, description);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MapPointImplCopyWith<_$MapPointImpl> get copyWith =>
      __$$MapPointImplCopyWithImpl<_$MapPointImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MapPointImplToJson(
      this,
    );
  }
}

abstract class _MapPoint extends MapPoint {
  const factory _MapPoint(
      {required final String id,
      required final double lat,
      required final double lng,
      required final PointType type,
      final String? title,
      final String? userId,
      final String? description}) = _$MapPointImpl;
  const _MapPoint._() : super._();

  factory _MapPoint.fromJson(Map<String, dynamic> json) =
      _$MapPointImpl.fromJson;

  @override
  String get id;
  @override
  double get lat;
  @override
  double get lng;
  @override
  PointType get type;
  @override
  String? get title;
  @override
  String? get userId;
  @override
  String? get description;
  @override
  @JsonKey(ignore: true)
  _$$MapPointImplCopyWith<_$MapPointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

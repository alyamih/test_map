// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'map_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MapEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadPoints,
    required TResult Function(MapPoint point) addPoint,
    required TResult Function(MapPoint point) deletePoint,
    required TResult Function(Set<PointType> filters) updateFilters,
    required TResult Function(PointType type) toggleFilter,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadPoints,
    TResult? Function(MapPoint point)? addPoint,
    TResult? Function(MapPoint point)? deletePoint,
    TResult? Function(Set<PointType> filters)? updateFilters,
    TResult? Function(PointType type)? toggleFilter,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadPoints,
    TResult Function(MapPoint point)? addPoint,
    TResult Function(MapPoint point)? deletePoint,
    TResult Function(Set<PointType> filters)? updateFilters,
    TResult Function(PointType type)? toggleFilter,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadPoints value) loadPoints,
    required TResult Function(AddPoint value) addPoint,
    required TResult Function(DeletePoint value) deletePoint,
    required TResult Function(UpdateFilters value) updateFilters,
    required TResult Function(ToggleFilter value) toggleFilter,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadPoints value)? loadPoints,
    TResult? Function(AddPoint value)? addPoint,
    TResult? Function(DeletePoint value)? deletePoint,
    TResult? Function(UpdateFilters value)? updateFilters,
    TResult? Function(ToggleFilter value)? toggleFilter,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadPoints value)? loadPoints,
    TResult Function(AddPoint value)? addPoint,
    TResult Function(DeletePoint value)? deletePoint,
    TResult Function(UpdateFilters value)? updateFilters,
    TResult Function(ToggleFilter value)? toggleFilter,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MapEventCopyWith<$Res> {
  factory $MapEventCopyWith(MapEvent value, $Res Function(MapEvent) then) =
      _$MapEventCopyWithImpl<$Res, MapEvent>;
}

/// @nodoc
class _$MapEventCopyWithImpl<$Res, $Val extends MapEvent>
    implements $MapEventCopyWith<$Res> {
  _$MapEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$LoadPointsImplCopyWith<$Res> {
  factory _$$LoadPointsImplCopyWith(
          _$LoadPointsImpl value, $Res Function(_$LoadPointsImpl) then) =
      __$$LoadPointsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadPointsImplCopyWithImpl<$Res>
    extends _$MapEventCopyWithImpl<$Res, _$LoadPointsImpl>
    implements _$$LoadPointsImplCopyWith<$Res> {
  __$$LoadPointsImplCopyWithImpl(
      _$LoadPointsImpl _value, $Res Function(_$LoadPointsImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$LoadPointsImpl implements LoadPoints {
  const _$LoadPointsImpl();

  @override
  String toString() {
    return 'MapEvent.loadPoints()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadPointsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadPoints,
    required TResult Function(MapPoint point) addPoint,
    required TResult Function(MapPoint point) deletePoint,
    required TResult Function(Set<PointType> filters) updateFilters,
    required TResult Function(PointType type) toggleFilter,
  }) {
    return loadPoints();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadPoints,
    TResult? Function(MapPoint point)? addPoint,
    TResult? Function(MapPoint point)? deletePoint,
    TResult? Function(Set<PointType> filters)? updateFilters,
    TResult? Function(PointType type)? toggleFilter,
  }) {
    return loadPoints?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadPoints,
    TResult Function(MapPoint point)? addPoint,
    TResult Function(MapPoint point)? deletePoint,
    TResult Function(Set<PointType> filters)? updateFilters,
    TResult Function(PointType type)? toggleFilter,
    required TResult orElse(),
  }) {
    if (loadPoints != null) {
      return loadPoints();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadPoints value) loadPoints,
    required TResult Function(AddPoint value) addPoint,
    required TResult Function(DeletePoint value) deletePoint,
    required TResult Function(UpdateFilters value) updateFilters,
    required TResult Function(ToggleFilter value) toggleFilter,
  }) {
    return loadPoints(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadPoints value)? loadPoints,
    TResult? Function(AddPoint value)? addPoint,
    TResult? Function(DeletePoint value)? deletePoint,
    TResult? Function(UpdateFilters value)? updateFilters,
    TResult? Function(ToggleFilter value)? toggleFilter,
  }) {
    return loadPoints?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadPoints value)? loadPoints,
    TResult Function(AddPoint value)? addPoint,
    TResult Function(DeletePoint value)? deletePoint,
    TResult Function(UpdateFilters value)? updateFilters,
    TResult Function(ToggleFilter value)? toggleFilter,
    required TResult orElse(),
  }) {
    if (loadPoints != null) {
      return loadPoints(this);
    }
    return orElse();
  }
}

abstract class LoadPoints implements MapEvent {
  const factory LoadPoints() = _$LoadPointsImpl;
}

/// @nodoc
abstract class _$$AddPointImplCopyWith<$Res> {
  factory _$$AddPointImplCopyWith(
          _$AddPointImpl value, $Res Function(_$AddPointImpl) then) =
      __$$AddPointImplCopyWithImpl<$Res>;
  @useResult
  $Res call({MapPoint point});

  $MapPointCopyWith<$Res> get point;
}

/// @nodoc
class __$$AddPointImplCopyWithImpl<$Res>
    extends _$MapEventCopyWithImpl<$Res, _$AddPointImpl>
    implements _$$AddPointImplCopyWith<$Res> {
  __$$AddPointImplCopyWithImpl(
      _$AddPointImpl _value, $Res Function(_$AddPointImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? point = null,
  }) {
    return _then(_$AddPointImpl(
      null == point
          ? _value.point
          : point // ignore: cast_nullable_to_non_nullable
              as MapPoint,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $MapPointCopyWith<$Res> get point {
    return $MapPointCopyWith<$Res>(_value.point, (value) {
      return _then(_value.copyWith(point: value));
    });
  }
}

/// @nodoc

class _$AddPointImpl implements AddPoint {
  const _$AddPointImpl(this.point);

  @override
  final MapPoint point;

  @override
  String toString() {
    return 'MapEvent.addPoint(point: $point)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddPointImpl &&
            (identical(other.point, point) || other.point == point));
  }

  @override
  int get hashCode => Object.hash(runtimeType, point);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AddPointImplCopyWith<_$AddPointImpl> get copyWith =>
      __$$AddPointImplCopyWithImpl<_$AddPointImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadPoints,
    required TResult Function(MapPoint point) addPoint,
    required TResult Function(MapPoint point) deletePoint,
    required TResult Function(Set<PointType> filters) updateFilters,
    required TResult Function(PointType type) toggleFilter,
  }) {
    return addPoint(point);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadPoints,
    TResult? Function(MapPoint point)? addPoint,
    TResult? Function(MapPoint point)? deletePoint,
    TResult? Function(Set<PointType> filters)? updateFilters,
    TResult? Function(PointType type)? toggleFilter,
  }) {
    return addPoint?.call(point);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadPoints,
    TResult Function(MapPoint point)? addPoint,
    TResult Function(MapPoint point)? deletePoint,
    TResult Function(Set<PointType> filters)? updateFilters,
    TResult Function(PointType type)? toggleFilter,
    required TResult orElse(),
  }) {
    if (addPoint != null) {
      return addPoint(point);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadPoints value) loadPoints,
    required TResult Function(AddPoint value) addPoint,
    required TResult Function(DeletePoint value) deletePoint,
    required TResult Function(UpdateFilters value) updateFilters,
    required TResult Function(ToggleFilter value) toggleFilter,
  }) {
    return addPoint(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadPoints value)? loadPoints,
    TResult? Function(AddPoint value)? addPoint,
    TResult? Function(DeletePoint value)? deletePoint,
    TResult? Function(UpdateFilters value)? updateFilters,
    TResult? Function(ToggleFilter value)? toggleFilter,
  }) {
    return addPoint?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadPoints value)? loadPoints,
    TResult Function(AddPoint value)? addPoint,
    TResult Function(DeletePoint value)? deletePoint,
    TResult Function(UpdateFilters value)? updateFilters,
    TResult Function(ToggleFilter value)? toggleFilter,
    required TResult orElse(),
  }) {
    if (addPoint != null) {
      return addPoint(this);
    }
    return orElse();
  }
}

abstract class AddPoint implements MapEvent {
  const factory AddPoint(final MapPoint point) = _$AddPointImpl;

  MapPoint get point;
  @JsonKey(ignore: true)
  _$$AddPointImplCopyWith<_$AddPointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DeletePointImplCopyWith<$Res> {
  factory _$$DeletePointImplCopyWith(
          _$DeletePointImpl value, $Res Function(_$DeletePointImpl) then) =
      __$$DeletePointImplCopyWithImpl<$Res>;
  @useResult
  $Res call({MapPoint point});

  $MapPointCopyWith<$Res> get point;
}

/// @nodoc
class __$$DeletePointImplCopyWithImpl<$Res>
    extends _$MapEventCopyWithImpl<$Res, _$DeletePointImpl>
    implements _$$DeletePointImplCopyWith<$Res> {
  __$$DeletePointImplCopyWithImpl(
      _$DeletePointImpl _value, $Res Function(_$DeletePointImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? point = null,
  }) {
    return _then(_$DeletePointImpl(
      null == point
          ? _value.point
          : point // ignore: cast_nullable_to_non_nullable
              as MapPoint,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $MapPointCopyWith<$Res> get point {
    return $MapPointCopyWith<$Res>(_value.point, (value) {
      return _then(_value.copyWith(point: value));
    });
  }
}

/// @nodoc

class _$DeletePointImpl implements DeletePoint {
  const _$DeletePointImpl(this.point);

  @override
  final MapPoint point;

  @override
  String toString() {
    return 'MapEvent.deletePoint(point: $point)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeletePointImpl &&
            (identical(other.point, point) || other.point == point));
  }

  @override
  int get hashCode => Object.hash(runtimeType, point);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeletePointImplCopyWith<_$DeletePointImpl> get copyWith =>
      __$$DeletePointImplCopyWithImpl<_$DeletePointImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadPoints,
    required TResult Function(MapPoint point) addPoint,
    required TResult Function(MapPoint point) deletePoint,
    required TResult Function(Set<PointType> filters) updateFilters,
    required TResult Function(PointType type) toggleFilter,
  }) {
    return deletePoint(point);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadPoints,
    TResult? Function(MapPoint point)? addPoint,
    TResult? Function(MapPoint point)? deletePoint,
    TResult? Function(Set<PointType> filters)? updateFilters,
    TResult? Function(PointType type)? toggleFilter,
  }) {
    return deletePoint?.call(point);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadPoints,
    TResult Function(MapPoint point)? addPoint,
    TResult Function(MapPoint point)? deletePoint,
    TResult Function(Set<PointType> filters)? updateFilters,
    TResult Function(PointType type)? toggleFilter,
    required TResult orElse(),
  }) {
    if (deletePoint != null) {
      return deletePoint(point);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadPoints value) loadPoints,
    required TResult Function(AddPoint value) addPoint,
    required TResult Function(DeletePoint value) deletePoint,
    required TResult Function(UpdateFilters value) updateFilters,
    required TResult Function(ToggleFilter value) toggleFilter,
  }) {
    return deletePoint(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadPoints value)? loadPoints,
    TResult? Function(AddPoint value)? addPoint,
    TResult? Function(DeletePoint value)? deletePoint,
    TResult? Function(UpdateFilters value)? updateFilters,
    TResult? Function(ToggleFilter value)? toggleFilter,
  }) {
    return deletePoint?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadPoints value)? loadPoints,
    TResult Function(AddPoint value)? addPoint,
    TResult Function(DeletePoint value)? deletePoint,
    TResult Function(UpdateFilters value)? updateFilters,
    TResult Function(ToggleFilter value)? toggleFilter,
    required TResult orElse(),
  }) {
    if (deletePoint != null) {
      return deletePoint(this);
    }
    return orElse();
  }
}

abstract class DeletePoint implements MapEvent {
  const factory DeletePoint(final MapPoint point) = _$DeletePointImpl;

  MapPoint get point;
  @JsonKey(ignore: true)
  _$$DeletePointImplCopyWith<_$DeletePointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateFiltersImplCopyWith<$Res> {
  factory _$$UpdateFiltersImplCopyWith(
          _$UpdateFiltersImpl value, $Res Function(_$UpdateFiltersImpl) then) =
      __$$UpdateFiltersImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Set<PointType> filters});
}

/// @nodoc
class __$$UpdateFiltersImplCopyWithImpl<$Res>
    extends _$MapEventCopyWithImpl<$Res, _$UpdateFiltersImpl>
    implements _$$UpdateFiltersImplCopyWith<$Res> {
  __$$UpdateFiltersImplCopyWithImpl(
      _$UpdateFiltersImpl _value, $Res Function(_$UpdateFiltersImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? filters = null,
  }) {
    return _then(_$UpdateFiltersImpl(
      null == filters
          ? _value._filters
          : filters // ignore: cast_nullable_to_non_nullable
              as Set<PointType>,
    ));
  }
}

/// @nodoc

class _$UpdateFiltersImpl implements UpdateFilters {
  const _$UpdateFiltersImpl(final Set<PointType> filters) : _filters = filters;

  final Set<PointType> _filters;
  @override
  Set<PointType> get filters {
    if (_filters is EqualUnmodifiableSetView) return _filters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_filters);
  }

  @override
  String toString() {
    return 'MapEvent.updateFilters(filters: $filters)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateFiltersImpl &&
            const DeepCollectionEquality().equals(other._filters, _filters));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_filters));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateFiltersImplCopyWith<_$UpdateFiltersImpl> get copyWith =>
      __$$UpdateFiltersImplCopyWithImpl<_$UpdateFiltersImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadPoints,
    required TResult Function(MapPoint point) addPoint,
    required TResult Function(MapPoint point) deletePoint,
    required TResult Function(Set<PointType> filters) updateFilters,
    required TResult Function(PointType type) toggleFilter,
  }) {
    return updateFilters(filters);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadPoints,
    TResult? Function(MapPoint point)? addPoint,
    TResult? Function(MapPoint point)? deletePoint,
    TResult? Function(Set<PointType> filters)? updateFilters,
    TResult? Function(PointType type)? toggleFilter,
  }) {
    return updateFilters?.call(filters);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadPoints,
    TResult Function(MapPoint point)? addPoint,
    TResult Function(MapPoint point)? deletePoint,
    TResult Function(Set<PointType> filters)? updateFilters,
    TResult Function(PointType type)? toggleFilter,
    required TResult orElse(),
  }) {
    if (updateFilters != null) {
      return updateFilters(filters);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadPoints value) loadPoints,
    required TResult Function(AddPoint value) addPoint,
    required TResult Function(DeletePoint value) deletePoint,
    required TResult Function(UpdateFilters value) updateFilters,
    required TResult Function(ToggleFilter value) toggleFilter,
  }) {
    return updateFilters(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadPoints value)? loadPoints,
    TResult? Function(AddPoint value)? addPoint,
    TResult? Function(DeletePoint value)? deletePoint,
    TResult? Function(UpdateFilters value)? updateFilters,
    TResult? Function(ToggleFilter value)? toggleFilter,
  }) {
    return updateFilters?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadPoints value)? loadPoints,
    TResult Function(AddPoint value)? addPoint,
    TResult Function(DeletePoint value)? deletePoint,
    TResult Function(UpdateFilters value)? updateFilters,
    TResult Function(ToggleFilter value)? toggleFilter,
    required TResult orElse(),
  }) {
    if (updateFilters != null) {
      return updateFilters(this);
    }
    return orElse();
  }
}

abstract class UpdateFilters implements MapEvent {
  const factory UpdateFilters(final Set<PointType> filters) =
      _$UpdateFiltersImpl;

  Set<PointType> get filters;
  @JsonKey(ignore: true)
  _$$UpdateFiltersImplCopyWith<_$UpdateFiltersImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ToggleFilterImplCopyWith<$Res> {
  factory _$$ToggleFilterImplCopyWith(
          _$ToggleFilterImpl value, $Res Function(_$ToggleFilterImpl) then) =
      __$$ToggleFilterImplCopyWithImpl<$Res>;
  @useResult
  $Res call({PointType type});
}

/// @nodoc
class __$$ToggleFilterImplCopyWithImpl<$Res>
    extends _$MapEventCopyWithImpl<$Res, _$ToggleFilterImpl>
    implements _$$ToggleFilterImplCopyWith<$Res> {
  __$$ToggleFilterImplCopyWithImpl(
      _$ToggleFilterImpl _value, $Res Function(_$ToggleFilterImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
  }) {
    return _then(_$ToggleFilterImpl(
      null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as PointType,
    ));
  }
}

/// @nodoc

class _$ToggleFilterImpl implements ToggleFilter {
  const _$ToggleFilterImpl(this.type);

  @override
  final PointType type;

  @override
  String toString() {
    return 'MapEvent.toggleFilter(type: $type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToggleFilterImpl &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(runtimeType, type);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ToggleFilterImplCopyWith<_$ToggleFilterImpl> get copyWith =>
      __$$ToggleFilterImplCopyWithImpl<_$ToggleFilterImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadPoints,
    required TResult Function(MapPoint point) addPoint,
    required TResult Function(MapPoint point) deletePoint,
    required TResult Function(Set<PointType> filters) updateFilters,
    required TResult Function(PointType type) toggleFilter,
  }) {
    return toggleFilter(type);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadPoints,
    TResult? Function(MapPoint point)? addPoint,
    TResult? Function(MapPoint point)? deletePoint,
    TResult? Function(Set<PointType> filters)? updateFilters,
    TResult? Function(PointType type)? toggleFilter,
  }) {
    return toggleFilter?.call(type);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadPoints,
    TResult Function(MapPoint point)? addPoint,
    TResult Function(MapPoint point)? deletePoint,
    TResult Function(Set<PointType> filters)? updateFilters,
    TResult Function(PointType type)? toggleFilter,
    required TResult orElse(),
  }) {
    if (toggleFilter != null) {
      return toggleFilter(type);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadPoints value) loadPoints,
    required TResult Function(AddPoint value) addPoint,
    required TResult Function(DeletePoint value) deletePoint,
    required TResult Function(UpdateFilters value) updateFilters,
    required TResult Function(ToggleFilter value) toggleFilter,
  }) {
    return toggleFilter(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadPoints value)? loadPoints,
    TResult? Function(AddPoint value)? addPoint,
    TResult? Function(DeletePoint value)? deletePoint,
    TResult? Function(UpdateFilters value)? updateFilters,
    TResult? Function(ToggleFilter value)? toggleFilter,
  }) {
    return toggleFilter?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadPoints value)? loadPoints,
    TResult Function(AddPoint value)? addPoint,
    TResult Function(DeletePoint value)? deletePoint,
    TResult Function(UpdateFilters value)? updateFilters,
    TResult Function(ToggleFilter value)? toggleFilter,
    required TResult orElse(),
  }) {
    if (toggleFilter != null) {
      return toggleFilter(this);
    }
    return orElse();
  }
}

abstract class ToggleFilter implements MapEvent {
  const factory ToggleFilter(final PointType type) = _$ToggleFilterImpl;

  PointType get type;
  @JsonKey(ignore: true)
  _$$ToggleFilterImplCopyWith<_$ToggleFilterImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$MapState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<MapPoint> points,
            Set<PointType> activeFilters, List<MapPoint>? filteredPoints)
        loaded,
    required TResult Function(String message) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<MapPoint> points, Set<PointType> activeFilters,
            List<MapPoint>? filteredPoints)?
        loaded,
    TResult? Function(String message)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<MapPoint> points, Set<PointType> activeFilters,
            List<MapPoint>? filteredPoints)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MapStateCopyWith<$Res> {
  factory $MapStateCopyWith(MapState value, $Res Function(MapState) then) =
      _$MapStateCopyWithImpl<$Res, MapState>;
}

/// @nodoc
class _$MapStateCopyWithImpl<$Res, $Val extends MapState>
    implements $MapStateCopyWith<$Res> {
  _$MapStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl value, $Res Function(_$InitialImpl) then) =
      __$$InitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'MapState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<MapPoint> points,
            Set<PointType> activeFilters, List<MapPoint>? filteredPoints)
        loaded,
    required TResult Function(String message) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<MapPoint> points, Set<PointType> activeFilters,
            List<MapPoint>? filteredPoints)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<MapPoint> points, Set<PointType> activeFilters,
            List<MapPoint>? filteredPoints)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements MapState {
  const factory _Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'MapState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<MapPoint> points,
            Set<PointType> activeFilters, List<MapPoint>? filteredPoints)
        loaded,
    required TResult Function(String message) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<MapPoint> points, Set<PointType> activeFilters,
            List<MapPoint>? filteredPoints)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<MapPoint> points, Set<PointType> activeFilters,
            List<MapPoint>? filteredPoints)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements MapState {
  const factory _Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$LoadedImplCopyWith<$Res> {
  factory _$$LoadedImplCopyWith(
          _$LoadedImpl value, $Res Function(_$LoadedImpl) then) =
      __$$LoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {List<MapPoint> points,
      Set<PointType> activeFilters,
      List<MapPoint>? filteredPoints});
}

/// @nodoc
class __$$LoadedImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$LoadedImpl>
    implements _$$LoadedImplCopyWith<$Res> {
  __$$LoadedImplCopyWithImpl(
      _$LoadedImpl _value, $Res Function(_$LoadedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? points = null,
    Object? activeFilters = null,
    Object? filteredPoints = freezed,
  }) {
    return _then(_$LoadedImpl(
      points: null == points
          ? _value._points
          : points // ignore: cast_nullable_to_non_nullable
              as List<MapPoint>,
      activeFilters: null == activeFilters
          ? _value._activeFilters
          : activeFilters // ignore: cast_nullable_to_non_nullable
              as Set<PointType>,
      filteredPoints: freezed == filteredPoints
          ? _value._filteredPoints
          : filteredPoints // ignore: cast_nullable_to_non_nullable
              as List<MapPoint>?,
    ));
  }
}

/// @nodoc

class _$LoadedImpl implements _Loaded {
  const _$LoadedImpl(
      {required final List<MapPoint> points,
      required final Set<PointType> activeFilters,
      final List<MapPoint>? filteredPoints})
      : _points = points,
        _activeFilters = activeFilters,
        _filteredPoints = filteredPoints;

  final List<MapPoint> _points;
  @override
  List<MapPoint> get points {
    if (_points is EqualUnmodifiableListView) return _points;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_points);
  }

  final Set<PointType> _activeFilters;
  @override
  Set<PointType> get activeFilters {
    if (_activeFilters is EqualUnmodifiableSetView) return _activeFilters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_activeFilters);
  }

  final List<MapPoint>? _filteredPoints;
  @override
  List<MapPoint>? get filteredPoints {
    final value = _filteredPoints;
    if (value == null) return null;
    if (_filteredPoints is EqualUnmodifiableListView) return _filteredPoints;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'MapState.loaded(points: $points, activeFilters: $activeFilters, filteredPoints: $filteredPoints)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadedImpl &&
            const DeepCollectionEquality().equals(other._points, _points) &&
            const DeepCollectionEquality()
                .equals(other._activeFilters, _activeFilters) &&
            const DeepCollectionEquality()
                .equals(other._filteredPoints, _filteredPoints));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_points),
      const DeepCollectionEquality().hash(_activeFilters),
      const DeepCollectionEquality().hash(_filteredPoints));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
      __$$LoadedImplCopyWithImpl<_$LoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<MapPoint> points,
            Set<PointType> activeFilters, List<MapPoint>? filteredPoints)
        loaded,
    required TResult Function(String message) error,
  }) {
    return loaded(points, activeFilters, filteredPoints);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<MapPoint> points, Set<PointType> activeFilters,
            List<MapPoint>? filteredPoints)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    return loaded?.call(points, activeFilters, filteredPoints);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<MapPoint> points, Set<PointType> activeFilters,
            List<MapPoint>? filteredPoints)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(points, activeFilters, filteredPoints);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class _Loaded implements MapState {
  const factory _Loaded(
      {required final List<MapPoint> points,
      required final Set<PointType> activeFilters,
      final List<MapPoint>? filteredPoints}) = _$LoadedImpl;

  List<MapPoint> get points;
  Set<PointType> get activeFilters;
  List<MapPoint>? get filteredPoints;
  @JsonKey(ignore: true)
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
          _$ErrorImpl value, $Res Function(_$ErrorImpl) then) =
      __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
      _$ErrorImpl _value, $Res Function(_$ErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$ErrorImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ErrorImpl implements _Error {
  const _$ErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'MapState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<MapPoint> points,
            Set<PointType> activeFilters, List<MapPoint>? filteredPoints)
        loaded,
    required TResult Function(String message) error,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<MapPoint> points, Set<PointType> activeFilters,
            List<MapPoint>? filteredPoints)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<MapPoint> points, Set<PointType> activeFilters,
            List<MapPoint>? filteredPoints)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _Error implements MapState {
  const factory _Error(final String message) = _$ErrorImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

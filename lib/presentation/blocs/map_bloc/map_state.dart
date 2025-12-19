part of 'map_bloc.dart';

@freezed
class MapState with _$MapState {
  const factory MapState.initial() = _Initial;
  const factory MapState.loading() = _Loading;
  const factory MapState.loaded({
    required List<MapPoint> points,
    required Set<PointType> activeFilters,
    List<MapPoint>? filteredPoints,
  }) = _Loaded;
  const factory MapState.error(String message) = _Error;
}

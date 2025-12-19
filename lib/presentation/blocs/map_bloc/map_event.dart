part of 'map_bloc.dart';

@freezed
class MapEvent with _$MapEvent {
  const factory MapEvent.loadPoints() = LoadPoints;
  const factory MapEvent.addPoint(MapPoint point) = AddPoint;
  const factory MapEvent.deletePoint(MapPoint point) = DeletePoint;
  const factory MapEvent.updateFilters(Set<PointType> filters) = UpdateFilters;
  const factory MapEvent.toggleFilter(PointType type) = ToggleFilter;
}

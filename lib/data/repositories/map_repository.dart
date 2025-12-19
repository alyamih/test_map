import 'package:test_map/data/datasources/local_storage.dart';
import 'package:test_map/data/models/map_point.dart';

class MapRepository {
  final LocalStorage _localStorage = LocalStorage();

  Future<List<MapPoint>> getPoints() async {
    return await _localStorage.getPoints();
  }

  Future<void> addPoint(MapPoint point) async {
    await _localStorage.addPoint(point);
  }

  Future<void> deletePoint(String id) async {
    await _localStorage.deletePoint(id);
  }

  Future<List<MapPoint>> getFilteredPoints(Set<PointType> filters) async {
    final points = await getPoints();
    if (filters.isEmpty) return points;
    return points.where((point) => filters.contains(point.type)).toList();
  }
}

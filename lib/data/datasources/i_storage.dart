import 'package:test_map/data/models/map_point.dart';

abstract interface class IStorage {
  Future<void> savePoints(List<MapPoint> points);
  Future<List<MapPoint>> getPoints();
  Future<void> addPoint(MapPoint point);
  Future<void> deletePoint(String id);
}

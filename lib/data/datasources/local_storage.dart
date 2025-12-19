import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_map/data/datasources/i_storage.dart';
import 'package:test_map/data/models/map_point.dart';

class LocalStorage implements IStorage {
  static const String _pointsKey = 'map_points';
  @override
  Future<List<MapPoint>> getPoints() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_pointsKey);

    if (jsonString == null) return [];

    try {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.map((json) => MapPoint.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> savePoints(List<MapPoint> points) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = points.map((point) => point.toJson()).toList();
    final jsonString = jsonEncode(jsonList);
    await prefs.setString(_pointsKey, jsonString);
  }

  @override
  Future<void> addPoint(MapPoint point) async {
    final points = await getPoints();
    points.add(point);
    await savePoints(points);
  }

  @override
  Future<void> deletePoint(String id) async {
    final points = await getPoints();
    points.removeWhere((point) => point.id == id);
    await savePoints(points);
  }
}

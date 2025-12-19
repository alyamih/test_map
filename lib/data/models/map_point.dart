import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'map_point.freezed.dart';
part 'map_point.g.dart';

enum PointType { toilet, wifi, atm }

@freezed
class MapPoint with _$MapPoint {
  const MapPoint._();

  const factory MapPoint({
    required String id,
    required double lat,
    required double lng,
    required PointType type,
    String? title,
    String? userId,
    String? description,
  }) = _MapPoint;

  factory MapPoint.create({
    required double lat,
    required double lng,
    required PointType type,
    String? title,
    String? description,
  }) {
    return MapPoint(
      id: const Uuid().v4(),
      lat: lat,
      lng: lng,
      type: type,
      title: title,
      description: description,
    );
  }

  factory MapPoint.fromJson(Map<String, dynamic> json) =>
      _$MapPointFromJson(json);
}

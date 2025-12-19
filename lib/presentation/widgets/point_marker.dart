import 'package:flutter/cupertino.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:test_map/data/models/map_point.dart';

Marker createPointMarker({
  required MapPoint point,
  required VoidCallback onTap,
}) {
  return Marker(
    point: LatLng(point.lat, point.lng),
    width: 48,
    height: 48,
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: _getTypeColor(point.type).withOpacity(0.9),
          shape: BoxShape.circle,
          border: Border.all(color: CupertinoColors.white, width: 3),
          boxShadow: [
            BoxShadow(
              color: CupertinoColors.systemGrey.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Center(
          child: Icon(
            _getTypeIcon(point.type),
            color: CupertinoColors.white,
            size: 22,
          ),
        ),
      ),
    ),
  );
}

IconData _getTypeIcon(PointType type) {
  return {
    PointType.toilet: CupertinoIcons.drop,
    PointType.wifi: CupertinoIcons.wifi,
    PointType.atm: CupertinoIcons.money_dollar,
  }[type]!;
}

Color _getTypeColor(PointType type) {
  return {
    PointType.toilet: CupertinoColors.systemBlue,
    PointType.wifi: CupertinoColors.systemGreen,
    PointType.atm: CupertinoColors.systemOrange,
  }[type]!;
}

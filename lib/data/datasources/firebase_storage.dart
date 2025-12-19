import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:test_map/data/datasources/i_storage.dart';
import 'package:test_map/data/models/map_point.dart';

class FirebaseStorage implements IStorage {
  FirebaseFirestore get dataSource => FirebaseFirestore.instance;

  @override
  Future<MapPoint> addPoint(MapPoint point) async {
    await dataSource
        .collection('points')
        .doc('${point.id}_${FirebaseAuth.instance.currentUser?.uid}')
        .set(
          point
              .copyWith(userId: FirebaseAuth.instance.currentUser?.uid)
              .toJson(),
        );

    return point.copyWith(userId: FirebaseAuth.instance.currentUser?.uid);
  }

  @override
  Future<void> deletePoint(String id) async {
    dataSource
        .collection('points')
        .doc('${id}_${FirebaseAuth.instance.currentUser?.uid}')
        .delete();
  }

  @override
  Future<List<MapPoint>> getPoints() {
    return dataSource
        .collection('points')
        .where('userId', isEqualTo: FirebaseAuth.instance.currentUser?.uid)
        .get()
        .then((value) {
          return value.docs.map((e) {
            return MapPoint.fromJson(e.data());
          }).toList();
        });
  }

  @override
  Future<void> savePoints(List<MapPoint> points) async {
    for (var point in points) {
      dataSource
          .collection('points')
          .doc('${point.id}_${FirebaseAuth.instance.currentUser?.uid}')
          .set(
            point
                .copyWith(userId: FirebaseAuth.instance.currentUser?.uid)
                .toJson(),
          );
    }
  }
}

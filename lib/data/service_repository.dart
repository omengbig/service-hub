import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/service_item.dart';

class ServiceRepository {
  ServiceRepository({
    required FirebaseFirestore firestore,
    required String userId,
  }) : _services =
            firestore.collection('users').doc(userId).collection('services');

  final CollectionReference<Map<String, dynamic>> _services;

  Stream<List<ServiceItem>> watchServices() {
    return _services.orderBy('createdAt', descending: true).snapshots().map(
          (snapshot) => snapshot.docs.map(ServiceItem.fromDocument).toList(),
        );
  }

  Future<void> create({
    required String title,
    required String description,
    required int iconCode,
  }) async {
    await _services.add({
      'title': title,
      'description': description,
      'iconCode': iconCode,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> update({
    required String id,
    required String title,
    required String description,
    required int iconCode,
  }) async {
    await _services.doc(id).update({
      'title': title,
      'description': description,
      'iconCode': iconCode,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> delete(String id) => _services.doc(id).delete();
}

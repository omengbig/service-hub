import 'package:cloud_firestore/cloud_firestore.dart';

class ServiceItem {
  const ServiceItem({
    required this.id,
    required this.title,
    required this.description,
    required this.iconCode,
  });

  final String id;
  final String title;
  final String description;
  final int iconCode;

  factory ServiceItem.fromDocument(
    QueryDocumentSnapshot<Map<String, dynamic>> document,
  ) {
    final data = document.data();
    return ServiceItem(
      id: document.id,
      title: data['title'] as String,
      description: data['description'] as String,
      iconCode: data['iconCode'] as int,
    );
  }
}

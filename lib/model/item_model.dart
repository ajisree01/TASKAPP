import 'package:cloud_firestore/cloud_firestore.dart';

class Item {
  final String id;
  final String title;
  final String description;
  final String status;
  final DateTime createdDate;

  Item({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.createdDate,
  });

  factory Item.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;
    return Item(
      id: doc.id,
      title: data?['title'] ?? '',
      description: data?['description'] ?? '',
      status: data?['status'] ?? 'Pending',
      createdDate:
          (data?['createdDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  factory Item.fromMap(Map<String, dynamic> map, {required String id}) {
    return Item(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      status: map['status'] ?? 'Pending',
      createdDate:
          DateTime.tryParse(map['createdDate'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'description': description,
      'status': status,
      'createdDate': Timestamp.fromDate(createdDate),
    };
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'status': status,
      'createdDate': createdDate.toIso8601String(),
    };
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';

class DrivingCourse {
  final String? id; // Document ID from Firestore
  final String title;
  final String description;
  final String instructorName;
  final String duration;
  final String price;
  final String category;
  final DateTime createdAt;
  final String status;

  // Constructor
  DrivingCourse({
    this.id,
    required this.title,
    required this.description,
    required this.instructorName,
    required this.duration,
    required this.price,
    required this.category,
    required this.createdAt,
    required this.status,
  });

  // Factory method to create a DrivingCourse from a map (for deserialization)
  factory DrivingCourse.fromMap(Map<String, dynamic> map, String docId) {
    // Handle both old format (with courseImage) and new format (without)
    DateTime createdAt;
    try {
      if (map['createdAt'] is String) {
        createdAt = DateTime.parse(map['createdAt']);
      } else if (map['createdAt'] is Timestamp) {
        createdAt = (map['createdAt'] as Timestamp).toDate();
      } else {
        createdAt = DateTime.now();
      }
    } catch (e) {
      createdAt = DateTime.now();
    }

    return DrivingCourse(
      id: docId,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      instructorName: map['instructorName'] ?? '',
      duration: map['duration'] ?? '',
      price: map['price'] ?? '0',
      category: map['category'] ?? '',
      createdAt: createdAt,
      status: map['status'] ?? 'Active',
    );
  }

  // Method to convert a DrivingCourse object to a map (for serialization)
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'instructorName': instructorName,
      'duration': duration,
      'price': price,
      'category': category,
      'createdAt': createdAt.toIso8601String(),
      'status': status,
    };
  }

  // Create a copy with updated status
  DrivingCourse copyWith({String? status}) {
    return DrivingCourse(
      id: id,
      title: title,
      description: description,
      instructorName: instructorName,
      duration: duration,
      price: price,
      category: category,
      createdAt: createdAt,
      status: status ?? this.status,
    );
  }
}

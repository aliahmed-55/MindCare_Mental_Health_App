import 'package:cloud_firestore/cloud_firestore.dart';

class MoodModel {
  final String? id; // Firestore document ID (null for guest)
  final String mood;
  final List<String> triggers;
  final String notes;
  final DateTime date;

  MoodModel({
    this.id,
    required this.mood,
    required this.triggers,
    required this.notes,
    required this.date,
  });

  // Convert to Map for Firestore
  Map<String, dynamic> toFirestore() => {
    'mood': mood,
    'triggers': triggers,
    'notes': notes,
    'date': date.toIso8601String(),
  };

  // Create from Firestore document snapshot
  factory MoodModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return MoodModel(
      id: doc.id,
      mood: data['mood'],
      triggers: List<String>.from(data['triggers']),
      notes: data['notes'],
      date: DateTime.parse(data['date']),
    );
  }

  // Convert to Map for local storage (GetStorage)
  Map<String, dynamic> toLocalMap() => {
    'id': id,
    'mood': mood,
    'triggers': triggers,
    'notes': notes,
    'date': date.toIso8601String(),
  };

  // Create from local storage map
  factory MoodModel.fromLocalMap(Map<String, dynamic> map) {
    return MoodModel(
      id: map['id'],
      mood: map['mood'],
      triggers: List<String>.from(map['triggers']),
      notes: map['notes'],
      date: DateTime.parse(map['date']),
    );
  }
}

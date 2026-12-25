import 'package:cloud_firestore/cloud_firestore.dart';

class Groupe {
  String id;
  String nom;
  String description;
  DateTime createdAt;
  int studentCount;

  Groupe({
    required this.id,
    required this.nom,
    required this.description,
    required this.createdAt,
    this.studentCount = 0,
  });

  factory Groupe.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return Groupe(
      id: doc.id,
      nom: data['nom'] ?? '',
      description: data['description'] ?? '',
      createdAt: data['createdAt'] != null 
          ? DateTime.parse(data['createdAt']) 
          : DateTime.now(),
      studentCount: data['studentCount'] ?? 0,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'nom': nom,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
      'studentCount': studentCount,
    };
  }
}
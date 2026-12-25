import 'package:cloud_firestore/cloud_firestore.dart';

class Group {
  String id;
  String name;
  String description;
  DateTime createdAt;
  int studentCount;

  Group({
    required this.id,
    required this.name,
    required this.description,
    required this.createdAt,
    this.studentCount = 0,
  });

  factory Group.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return Group(
      id: doc.id,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      createdAt: data['createdAt'] != null
          ? DateTime.parse(data['createdAt'])
          : DateTime.now(),
      studentCount: data['studentCount'] ?? 0,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
      'studentCount': studentCount,
    };
  }
}

class Etudiant {
  String id;
  String nom;
  String prenom;
  String email;
  String groupeId;
  String numCarte;
  String adresse;
  DateTime createdAt;

  Etudiant({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.email,
    required this.groupeId,
    required this.numCarte,
    required this.adresse,
    required this.createdAt,
  });

  factory Etudiant.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return Etudiant(
      id: doc.id,
      nom: data['nom'] ?? '',
      prenom: data['prenom'] ?? '',
      email: data['email'] ?? '',
      groupeId: data['groupeId'] ?? '',
      numCarte: data['numCarte'] ?? '',
      adresse: data['adresse'] ?? '',
      createdAt: data['createdAt'] != null 
          ? DateTime.parse(data['createdAt']) 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'nom': nom,
      'prenom': prenom,
      'email': email,
      'groupeId': groupeId,
      'numCarte': numCarte,
      'adresse': adresse,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  String get fullName => '$prenom $nom';
}

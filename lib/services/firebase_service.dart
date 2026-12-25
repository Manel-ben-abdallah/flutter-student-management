import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:developer' as developer;

class FirebaseService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ============ AUTH ============
  static Future<User?> signIn(String email, String password) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user;
    } catch (e) {
      developer.log('❌ Erreur connexion: $e', error: e);
      rethrow;
    }
  }

  static Future<User?> signUp(String email, String password) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user;
    } catch (e) {
      developer.log('❌ Erreur inscription: $e', error: e);
      rethrow;
    }
  }

  static Future<void> signOut() async {
    await _auth.signOut();
  }

  static User? get currentUser => _auth.currentUser;

  // ============ GROUPES ============
  
  /// Récupérer tous les groupes en temps réel
  static Stream<List<dynamic>> getGroupes() {
    return _firestore
        .collection('groupes')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => doc.data() as Map<String, dynamic>)
              .toList();
        });
  }

  /// Ajouter un groupe
  static Future<void> addGroupe(String nom, String description) async {
    try {
      await _firestore.collection('groupes').add({
        'nom': nom,
        'description': description,
        'createdAt': DateTime.now().toIso8601String(),
        'studentCount': 0,
      });
      developer.log('✅ Groupe ajouté');
    } catch (e) {
      developer.log('❌ Erreur ajout groupe: $e', error: e);
      rethrow;
    }
  }

  /// Modifier un groupe
  static Future<void> updateGroupe(
    String groupeId,
    String nom,
    String description,
  ) async {
    try {
      await _firestore.collection('groupes').doc(groupeId).update({
        'nom': nom,
        'description': description,
      });
      developer.log('✅ Groupe modifié');
    } catch (e) {
      developer.log('❌ Erreur modification groupe: $e', error: e);
      rethrow;
    }
  }

  /// Supprimer un groupe
  static Future<void> deleteGroupe(String groupeId) async {
    try {
      // Supprimer tous les étudiants du groupe
      final etudiants = await _firestore
          .collection('etudiants')
          .where('groupeId', isEqualTo: groupeId)
          .get();

      for (var doc in etudiants.docs) {
        await doc.reference.delete();
      }

      // Supprimer le groupe
      await _firestore.collection('groupes').doc(groupeId).delete();
      developer.log('✅ Groupe supprimé');
    } catch (e) {
      developer.log('❌ Erreur suppression groupe: $e', error: e);
      rethrow;
    }
  }

  // ============ ÉTUDIANTS ============

  /// Récupérer les étudiants d'un groupe
  static Stream<List<dynamic>> getEtudiantsByGroupe(String groupeId) {
    return _firestore
        .collection('etudiants')
        .where('groupeId', isEqualTo: groupeId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => {'id': doc.id, ...doc.data() as Map<String, dynamic>})
              .toList();
        });
  }

  /// Ajouter un étudiant
  static Future<void> addEtudiant({
    required String nom,
    required String prenom,
    required String email,
    required String groupeId,
    required String numCarte,
    required String adresse,
  }) async {
    try {
      await _firestore.collection('etudiants').add({
        'nom': nom,
        'prenom': prenom,
        'email': email,
        'groupeId': groupeId,
        'numCarte': numCarte,
        'adresse': adresse,
        'createdAt': DateTime.now().toIso8601String(),
      });

      // Incrémenter le compteur d'étudiants
      await _firestore.collection('groupes').doc(groupeId).update({
        'studentCount': FieldValue.increment(1),
      });

      developer.log('✅ Étudiant ajouté');
    } catch (e) {
      developer.log('❌ Erreur ajout étudiant: $e', error: e);
      rethrow;
    }
  }

  /// Modifier un étudiant
  static Future<void> updateEtudiant({
    required String etudiantId,
    required String nom,
    required String prenom,
    required String email,
    required String numCarte,
    required String adresse,
  }) async {
    try {
      await _firestore.collection('etudiants').doc(etudiantId).update({
        'nom': nom,
        'prenom': prenom,
        'email': email,
        'numCarte': numCarte,
        'adresse': adresse,
      });
      developer.log('✅ Étudiant modifié');
    } catch (e) {
      developer.log('❌ Erreur modification étudiant: $e', error: e);
      rethrow;
    }
  }

  /// Supprimer un étudiant
  static Future<void> deleteEtudiant({
    required String etudiantId,
    required String groupeId,
  }) async {
    try {
      await _firestore.collection('etudiants').doc(etudiantId).delete();

      // Décrémenter le compteur
      await _firestore.collection('groupes').doc(groupeId).update({
        'studentCount': FieldValue.increment(-1),
      });

      developer.log('✅ Étudiant supprimé');
    } catch (e) {
      developer.log('❌ Erreur suppression étudiant: $e', error: e);
      rethrow;
    }
  }
}

import '../services/firebase_service.dart';
import 'dart:developer' as developer;

class TestConnection {
  static Future<void> testFirebase() async {
    try {
      await FirebaseService.initialize();
      developer.log('✅ Firebase initialisé avec succès');

      // Test lecture étudiants
      final stream = FirebaseService.getEtudiants();
      stream.listen((etudiants) {
        developer.log('📊 ${etudiants.length} étudiant(s) trouvé(s)');
      });
    } catch (e) {
      developer.log('❌ Erreur: $e', error: e);
    }
  }
}

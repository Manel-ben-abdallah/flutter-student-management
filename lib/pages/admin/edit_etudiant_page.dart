import 'package:flutter/material.dart';
import '../../services/firebase_service.dart';
import '../../models/etudiant.dart';

class EditEtudiantPage extends StatefulWidget {
  final Etudiant etudiant;

  const EditEtudiantPage({super.key, required this.etudiant});

  @override
  State<EditEtudiantPage> createState() => _EditEtudiantPageState();
}

class _EditEtudiantPageState extends State<EditEtudiantPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nomController;
  late TextEditingController _prenomController;
  late TextEditingController _emailController;
  late TextEditingController _groupeController;
  late TextEditingController _numCarteController;
  late TextEditingController _adresseController;
  late TextEditingController _groupeIdController;

  @override
  void initState() {
    super.initState();
    _nomController = TextEditingController(text: widget.etudiant.nom);
    _prenomController = TextEditingController(text: widget.etudiant.prenom);
    _emailController = TextEditingController(text: widget.etudiant.email);
    _groupeController = TextEditingController(text: widget.etudiant.groupe);
    _numCarteController = TextEditingController(text: widget.etudiant.numCarte);
    _adresseController = TextEditingController(text: widget.etudiant.adresse);
    _groupeIdController = TextEditingController(text: widget.etudiant.groupeId);
  }

  @override
  void dispose() {
    _nomController.dispose();
    _prenomController.dispose();
    _emailController.dispose();
    _groupeController.dispose();
    _numCarteController.dispose();
    _adresseController.dispose();
    _groupeIdController.dispose();
    super.dispose();
  }

  Future<void> _updateEtudiant() async {
    if (_formKey.currentState!.validate()) {
      try {
        final etudiant = Etudiant(
          id: widget.etudiant.id,
          nom: _nomController.text.trim(),
          prenom: _prenomController.text.trim(),
          email: _emailController.text.trim(),
          groupe: _groupeController.text.trim(),
          numCarte: _numCarteController.text.trim(),
          adresse: _adresseController.text.trim(),
          groupeId: _groupeIdController.text.trim(),
        );

        await FirebaseService.updateEtudiant(widget.etudiant.id, etudiant);
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('✅ Étudiant modifié avec succès')),
          );
          Navigator.pop(context);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('❌ Erreur: $e')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Modifier Étudiant'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nomController,
                decoration: InputDecoration(
                  labelText: 'Nom',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                validator: (value) {
                  if (value?.isEmpty ?? true) return 'Veuillez entrer le nom';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _prenomController,
                decoration: InputDecoration(
                  labelText: 'Prénom',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                validator: (value) {
                  if (value?.isEmpty ?? true) return 'Veuillez entrer le prénom';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                validator: (value) {
                  if (value?.isEmpty ?? true) return 'Veuillez entrer l\'email';
                  if (!value!.contains('@')) return 'Email invalide';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _groupeController,
                decoration: InputDecoration(
                  labelText: 'Groupe',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _numCarteController,
                decoration: InputDecoration(
                  labelText: 'N° Carte',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                validator: (value) {
                  if (value?.isEmpty ?? true) return 'Veuillez entrer le N° carte';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _adresseController,
                decoration: InputDecoration(
                  labelText: 'Adresse',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                validator: (value) {
                  if (value?.isEmpty ?? true) return 'Veuillez entrer l\'adresse';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _groupeIdController,
                decoration: InputDecoration(
                  labelText: 'ID Groupe',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _updateEtudiant,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.blue,
                  ),
                  child: const Text(
                    'Enregistrer',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../../services/firebase_service.dart';
import '../../models/groupe.dart';

class GroupesPage extends StatefulWidget {
  const GroupesPage({super.key});

  @override
  State<GroupesPage> createState() => _GroupesPageState();
}

class _GroupesPageState extends State<GroupesPage> {
  final formKey = GlobalKey<FormState>();
  final nomController = TextEditingController();
  final filiereController = TextEditingController();

  bool isEditing = false;
  String? editingGroupeId;

  @override
  void dispose() {
    nomController.dispose();
    filiereController.dispose();
    super.dispose();
  }

  Future<void> _saveGroupe() async {
    if (formKey.currentState!.validate()) {
      try {
        final groupe = Groupe.create(
          nom: nomController.text.trim(),
          filiere: filiereController.text.trim(),
        );

        if (isEditing && editingGroupeId != null) {
          await FirebaseService.updateGroupe(editingGroupeId!, groupe);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('✅ Groupe modifié avec succès')),
            );
          }
        } else {
          await FirebaseService.addGroupe(groupe);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('✅ Groupe ajouté avec succès')),
            );
          }
        }

        if (mounted) {
          Navigator.of(context).pop();
          _resetForm();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('❌ Erreur: $e')));
        }
      }
    }
  }

  Future<void> _deleteGroupe(String groupeId) async {
    try {
      await FirebaseService.deleteGroupe(groupeId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('✅ Groupe supprimé avec succès')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('❌ Erreur: $e')));
      }
    }
  }

  void _confirmDelete(Groupe groupe) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirmer la suppression'),
          content: Text(
            'Êtes-vous sûr de vouloir supprimer le groupe "${groupe.nom}" ?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _deleteGroupe(groupe.id);
              },
              child: const Text(
                'Supprimer',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  void _resetForm() {
    nomController.clear();
    filiereController.clear();
    isEditing = false;
    editingGroupeId = null;
  }

  void _openGroupeForm({Groupe? groupe}) {
    if (groupe != null) {
      nomController.text = groupe.nom;
      filiereController.text = groupe.filiere;
      isEditing = true;
      editingGroupeId = groupe.id;
    } else {
      _resetForm();
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isEditing ? 'Modifier le groupe' : 'Ajouter un groupe'),
        content: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nomController,
                  decoration: InputDecoration(
                    labelText: 'Nom du groupe',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  validator: (value) {
                    if (value?.isEmpty ?? true) {
                      return 'Veuillez entrer le nom du groupe';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: filiereController,
                  decoration: InputDecoration(
                    labelText: 'Filière',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  validator: (value) {
                    if (value?.isEmpty ?? true) {
                      return 'Veuillez entrer la filière';
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: _saveGroupe,
            child: Text(isEditing ? 'Modifier' : 'Ajouter'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestion des Groupes'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: StreamBuilder<List<Groupe>>(
        stream: FirebaseService.getGroupes(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('❌ Erreur: ${snapshot.error}'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final groupes = snapshot.data ?? [];

          if (groupes.isEmpty) {
            return const Center(child: Text('📭 Aucun groupe trouvé'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: groupes.length,
            itemBuilder: (context, index) {
              final groupe = groupes[index];
              return Card(
                elevation: 2,
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(groupe.nom[0].toUpperCase()),
                  ),
                  title: Text(
                    groupe.nom,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(groupe.filiere),
                  trailing: PopupMenuButton(
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        child: const Row(
                          children: [
                            Icon(Icons.edit, size: 18),
                            SizedBox(width: 8),
                            Text('Modifier'),
                          ],
                        ),
                        onTap: () {
                          Future.delayed(Duration.zero, () {
                            _openGroupeForm(groupe: groupe);
                          });
                        },
                      ),
                      PopupMenuItem(
                        child: const Row(
                          children: [
                            Icon(Icons.delete, size: 18, color: Colors.red),
                            SizedBox(width: 8),
                            Text(
                              'Supprimer',
                              style: TextStyle(color: Colors.red),
                            ),
                          ],
                        ),
                        onTap: () {
                          Future.delayed(Duration.zero, () {
                            _confirmDelete(groupe);
                          });
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () => _openGroupeForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}

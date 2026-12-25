# Student management app (Flutter + Firebase)

![Flutter](https://img.shields.io/badge/-Flutter-3b5bdb?style=flat) ![Dart](https://img.shields.io/badge/-Dart-3b5bdb?style=flat) ![Firebase Auth](https://img.shields.io/badge/-Firebase_Auth-3b5bdb?style=flat) ![Cloud Firestore](https://img.shields.io/badge/-Cloud_Firestore-3b5bdb?style=flat) ![UML](https://img.shields.io/badge/-UML-3b5bdb?style=flat)

🇬🇧 English · [🇫🇷 Version française](#-version-française)

**Context** — Academic project — team of 2

Cross-platform app (Android, iOS, Web) with role-based login for administrators and students.

### Problem
Manage students and groups from one app, with different rights for admins and students.

### Architecture
![architecture](docs/architecture.svg?v=d66bfdf8)

`Requirements & UML` → `Flutter UI (admin / student)` → `Firebase Authentication (roles)` → `Cloud Firestore (CRUD)`

### My contribution
- Requirements analysis and UML use cases
- Flutter app for Android, iOS and Web
- Role-based authentication with Firebase
- CRUD on Firestore (students, groups)

### Tech stack
`Flutter` · `Dart` · `Firebase Auth` · `Cloud Firestore` · `UML`

### Repository content
- `lib/`
- `test/`

---

## 🇫🇷 Version française

### Application de gestion des étudiants (Flutter + Firebase)

**Contexte** — Projet académique — équipe de 2

Application multiplateforme (Android, iOS, Web) avec connexion par rôle pour administrateurs et étudiants.

### Problème
Gérer étudiants et groupes depuis une seule application, avec des droits différents pour admins et étudiants.

### Architecture
![architecture](docs/architecture.svg?v=d66bfdf8)

`Requirements & UML` → `Flutter UI (admin / student)` → `Firebase Authentication (roles)` → `Cloud Firestore (CRUD)`

### Ma contribution
- Analyse des besoins et cas d'utilisation UML
- Application Flutter pour Android, iOS et Web
- Authentification par rôle avec Firebase
- CRUD sur Firestore (étudiants, groupes)

### Technologies
`Flutter` · `Dart` · `Firebase Auth` · `Cloud Firestore` · `UML`

### Contenu du dépôt
- `lib/`
- `test/`

---

**Manel BEN ABDALLAH** · [LinkedIn](https://www.linkedin.com/in/manel-ben-abdallah) · manelbenabdallah.pro@gmail.com

> **Setup** — the Firebase configuration in `lib/main.dart` contains placeholders: create your own Firebase project and paste its web configuration (or run `flutterfire configure`). Platform folders (android/, ios/, web/) are generated: run `flutter create .` once after cloning.

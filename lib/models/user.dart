class UserModel {
  final String uid;
  final String email;
  final String role;
  final String? fullName;
  final DateTime createdAt;

  UserModel({
    required this.uid,
    required this.email,
    this.role = 'student',
    this.fullName,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'role': role,
      'fullName': fullName,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      role: map['role'] ?? 'student',
      fullName: map['fullName'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}

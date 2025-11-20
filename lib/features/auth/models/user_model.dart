// lib/features/auth/models/user_model.dart
class UserModel {
  final String id;
  final String name;
  final String email;
  final List<String> roles;
  final List<String>? tiendas;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.roles,
    this.tiendas,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      roles: List<String>.from(json['roles'] ?? []),
      tiendas: json['tiendas'] != null
          ? List<String>.from(json['tiendas'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'roles': roles,
    'tiendas': tiendas,
  };

  bool get isAdmin => roles.contains('ROLE_ADMIN');
  bool get isTendero => roles.contains('ROLE_TENDERO');
}
// lib/features/auth/models/register_response.dart
import 'user_model.dart';

class RegisterResponse {
  final bool success;
  final String message;
  final String? token;
  final UserModel? user;

  RegisterResponse({
    required this.success,
    required this.message,
    this.token,
    this.user,
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    return RegisterResponse(
      success: json['success'] ?? true, // ✅ Por defecto true si no se especifica
      message: json['message'] ?? 'Registro exitoso',
      token: json['token'],
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
    );
  }

  // ✅ CONSTRUCTOR PARA ÉXITO SIN DATOS
  factory RegisterResponse.successful() {
    return RegisterResponse(
      success: true,
      message: 'Usuario registrado correctamente',
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'token': token,
    'user': user?.toJson(),
  };
}
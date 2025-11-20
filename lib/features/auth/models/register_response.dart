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
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      token: json['token'],
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'token': token,
    'user': user?.toJson(),
  };
}
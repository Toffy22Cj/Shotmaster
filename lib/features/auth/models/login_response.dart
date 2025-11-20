// lib/features/auth/models/login_response.dart
class LoginResponse {
  final String token;
  final String? message;

  LoginResponse({
    required this.token,
    this.message,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json['token'] ?? '',
      message: json['message'],
    );
  }
}
import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../../core/config/api_config.dart';
import '../../../core/network/api_response.dart';
import '../../../core/utils/storage_util.dart';
import '../models/login_request.dart';
import '../models/login_response.dart';
import '../models/register_request.dart';
import '../models/register_response.dart';
import '../models/user_model.dart';

class AuthRepository {
  final ApiClient _apiClient;

  AuthRepository({required ApiClient apiClient}) : _apiClient = apiClient;

  Future<ApiResponse<LoginResponse>> login({
    required String email,
    required String password,
  }) async {
    try {
      final request = LoginRequest(email: email, password: password);

      final response = await _apiClient.post(
        ApiConfig.login,
        data: request.toJson(),
      );

      if (response.statusCode == 200) {
        final loginResponse = LoginResponse.fromJson(response.data);
        return ApiResponse.success(loginResponse);
      } else {
        return ApiResponse.error(
          message: _extractErrorMessage(response.data),
          statusCode: response.statusCode ?? 400,
        );
      }
    } on DioException catch (e) {
      return ApiResponse.error(
        message: _handleDioError(e),
        statusCode: e.response?.statusCode ?? 500,
      );
    } catch (e) {
      return ApiResponse.error(
        message: 'Error inesperado: $e',
        statusCode: 500,
      );
    }
  }

  Future<ApiResponse<RegisterResponse>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final request = RegisterRequest(
        name: name,
        email: email,
        password: password,
      );

      print('📝 Register Request: ${request.toJson()}');

      final response = await _apiClient.post(
        ApiConfig.register,
        data: request.toJson(),
      );

      print('✅ Register Response: ${response.statusCode}');
      print('📦 Register Data: ${response.data}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final registerResponse = RegisterResponse.fromJson(response.data);
        return ApiResponse.success(registerResponse);
      } else {
        return ApiResponse.error(
          message: _extractErrorMessage(response.data),
          statusCode: response.statusCode ?? 400,
        );
      }
    } on DioException catch (e) {
      print('❌ Register DioError: ${e.message}');
      print('📡 Error Response: ${e.response?.data}');
      return ApiResponse.error(
        message: _handleDioError(e),
        statusCode: e.response?.statusCode ?? 500,
      );
    } catch (e) {
      print('❌ Register Error: $e');
      return ApiResponse.error(
        message: 'Error inesperado: $e',
        statusCode: 500,
      );
    }
  }

  // Verificación básica del token
  Future<bool> hasValidToken() async {
    try {
      final token = StorageUtil.getToken();
      return token != null && token.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  // Obtener perfil del usuario (versión simplificada)
  Future<ApiResponse<UserModel>> getUserProfile() async {
    try {
      // Por ahora creamos un usuario básico
      // Más adelante puedes implementar la llamada real al backend
      final basicUser = UserModel(
        id: 'temp-id',
        name: 'Usuario ShopMaster',
        email: await _getUserEmailFromToken(),
        roles: ['ROLE_ADMIN'],
        tiendas: [],
      );

      return ApiResponse.success(basicUser);
    } catch (e) {
      return ApiResponse.error(
        message: 'Error al obtener perfil: $e',
        statusCode: 500,
      );
    }
  }

  // Métodos auxiliares
  String _extractErrorMessage(dynamic responseData) {
    if (responseData == null) return 'Error desconocido';
    if (responseData is String) return responseData;
    if (responseData is Map<String, dynamic>) {
      return responseData['message'] ??
          responseData['error'] ??
          'Error en la operación';
    }
    return 'Error en la operación';
  }

  String _handleDioError(DioException e) {
    if (e.response?.statusCode == 401) return 'Credenciales inválidas';
    if (e.response?.statusCode == 400) return 'Datos inválidos';
    if (e.response?.statusCode == 409) return 'El usuario ya existe';
    if (e.response?.statusCode == 500) return 'Error interno del servidor';

    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return 'Tiempo de conexión agotado';
    }

    return 'Error de conexión: ${e.message}';
  }

  Future<String> _getUserEmailFromToken() async {
    final userData = StorageUtil.getUserData();
    if (userData != null) {
      try {
        final Map<String, dynamic> userJson = json.decode(userData);
        return userJson['email'] ?? 'usuario@shopmaster.com';
      } catch (e) {
        return 'usuario@shopmaster.com';
      }
    }
    return 'usuario@shopmaster.com';
  }

  Future<void> saveUserDataAfterLogin(String email, String token) async {
    final userData = json.encode({
      'email': email,
      'token': token,
      'loginTime': DateTime.now().toIso8601String(),
    });
    await StorageUtil.saveUserData(userData);
    await StorageUtil.saveToken(token);
  }

  Future<void> clearUserData() async {
    await StorageUtil.removeToken();
    await StorageUtil.removeUserData();
  }
}
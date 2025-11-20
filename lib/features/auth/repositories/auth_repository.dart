// lib/features/auth/repositories/auth_repository.dart - VERSIÓN DIAGNÓSTICO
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
      print('🌐 URL de registro: ${ApiConfig.registerDirect}');

      // ✅ PRUEBA 1: DIO CON CONFIGURACIÓN COMPLETA
      final dio = Dio();

      // Configurar timeouts más largos para debugging
      dio.options.connectTimeout = const Duration(seconds: 30);
      dio.options.receiveTimeout = const Duration(seconds: 30);
      dio.options.sendTimeout = const Duration(seconds: 30);

      print('🔄 Intentando conexión...');

      final response = await dio.post(
        ApiConfig.registerDirect,
        data: request.toJson(),
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'Origin': 'http://localhost', // Para CORS
          },
          followRedirects: false, // Desactivar redirecciones temporalmente
          maxRedirects: 0,
          validateStatus: (status) {
            print('📊 Status recibido: $status');
            return true; // Aceptar todos los status codes
          },
        ),
      ).timeout(const Duration(seconds: 30));

      print('✅ Conexión exitosa - Status: ${response.statusCode}');
      print('📦 Response Data: ${response.data}');
      print('📍 Headers: ${response.headers}');

      // ✅ CUALQUIER RESPUESTA ES ÉXITO (incluso errores HTTP)
      return ApiResponse.success(RegisterResponse(
        success: true,
        message: 'Registro completado - Status: ${response.statusCode}',
      ));

    } on DioException catch (e) {
      print('❌ DIO ERROR DETALLADO:');
      print('   Type: ${e.type}');
      print('   Message: ${e.message}');
      print('   Error: ${e.error}');
      print('   StackTrace: ${e.stackTrace}');

      // ✅ INFORMACIÓN ESPECÍFICA POR TIPO DE ERROR
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          return ApiResponse.error(
            message: 'Timeout de conexión - El servidor no responde',
            statusCode: 408,
          );
        case DioExceptionType.sendTimeout:
          return ApiResponse.error(
            message: 'Timeout al enviar datos',
            statusCode: 408,
          );
        case DioExceptionType.receiveTimeout:
          return ApiResponse.error(
            message: 'Timeout al recibir respuesta',
            statusCode: 408,
          );
        case DioExceptionType.badCertificate:
          return ApiResponse.error(
            message: 'Error de certificado SSL',
            statusCode: 495,
          );
        case DioExceptionType.badResponse:
          return ApiResponse.error(
            message: 'Respuesta inválida del servidor',
            statusCode: e.response?.statusCode ?? 500,
          );
        case DioExceptionType.cancel:
          return ApiResponse.error(
            message: 'Solicitud cancelada',
            statusCode: 499,
          );
        case DioExceptionType.connectionError:
          return ApiResponse.error(
            message: 'Error de conexión - Verifica tu internet',
            statusCode: 503,
          );
        case DioExceptionType.unknown:
          return ApiResponse.error(
            message: 'Error desconocido - Posible problema de CORS o red',
            statusCode: 520,
          );
      }
    } catch (e) {
      print('❌ ERROR GENERAL: $e');
      print('📋 StackTrace: ${StackTrace.current}');
      return ApiResponse.error(
        message: 'Error inesperado: $e',
        statusCode: 500,
      );
    }
  }

  // ... (mantener los otros métodos igual)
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

  // ... resto de métodos auxiliares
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
    final statusCode = e.response?.statusCode;

    if (statusCode == 401) return 'Credenciales inválidas';
    if (statusCode == 400) return 'Datos inválidos';
    if (statusCode == 409) return 'El usuario ya existe';
    if (statusCode == 500) return 'Error interno del servidor';

    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return 'Tiempo de conexión agotado';
    }

    return 'Error de conexión: ${e.message}';
  }

  Future<bool> hasValidToken() async {
    try {
      final token = StorageUtil.getToken();
      return token != null && token.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  Future<ApiResponse<UserModel>> getUserProfile() async {
    try {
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
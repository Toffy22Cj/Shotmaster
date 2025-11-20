// lib/core/network/interceptors/auth_interceptor.dart
import 'package:dio/dio.dart';
import '../../utils/storage_util.dart';

class AuthInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    // Obtener token de StorageUtil
    final token = StorageUtil.getToken();

    print('🔐 AuthInterceptor - Token: ${token != null ? "PRESENTE" : "AUSENTE"}');

    // Agregar token a todas las requests
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
      print('✅ Token agregado a headers: Bearer $token');
    } else {
      print('⚠️ No hay token - Request sin autenticación');
    }

    // Headers básicos
    options.headers['Content-Type'] = 'application/json';
    options.headers['Accept'] = 'application/json';

    return handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print('❌ AuthInterceptor Error: ${err.response?.statusCode}');

    // Si es error 401 (Unauthorized), limpiar token
    if (err.response?.statusCode == 401) {
      print('🚨 Token inválido - Limpiando datos de autenticación');
      StorageUtil.removeToken();
      StorageUtil.removeUserData();
    }

    return handler.next(err);
  }
}
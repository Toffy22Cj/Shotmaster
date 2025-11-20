// lib/core/network/interceptors/logging_interceptor.dart
import 'package:dio/dio.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    print('🚀 REQUEST: ${options.method} ${options.baseUrl}${options.path}');
    print('📦 Headers: ${options.headers}');
    if (options.data != null) {
      print('📤 Body: ${options.data}');
    }
    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print('✅ RESPONSE: ${response.statusCode} ${response.requestOptions.baseUrl}${response.requestOptions.path}');

    // Verificar si la respuesta es HTML en lugar de JSON
    if (response.data is String && (response.data as String).contains('<!DOCTYPE html>')) {
      print('🚨 ¡ALERTA! La API está devolviendo HTML en lugar de JSON');
      print('📦 Response type: HTML');
      print('🔍 Posible causa: Token inválido o endpoint incorrecto');
    } else {
      print('📦 Data: ${response.data}');
    }

    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print('❌ ERROR: ${err.type} ${err.message}');
    print('📡 Response: ${err.response?.data}');
    return handler.next(err);
  }
}
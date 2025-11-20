// lib/features/dashboard/repositories/dashboard_repository.dart
import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../../core/config/api_config.dart';
import '../../../core/network/api_response.dart';
import '../models/tienda_model.dart';
import '../models/dashboard_metrics.dart';

class DashboardRepository {
  final ApiClient _apiClient;

  DashboardRepository({required ApiClient apiClient}) : _apiClient = apiClient;

  // Obtener tiendas del usuario
  Future<ApiResponse<List<TiendaModel>>> getTiendas() async {
    try {
      final response = await _apiClient.get(ApiConfig.tiendas);

      if (response.statusCode == 200) {
        final List<TiendaModel> tiendas = (response.data as List)
            .map((tiendaJson) => TiendaModel.fromJson(tiendaJson))
            .toList();
        return ApiResponse.success(tiendas);
      } else {
        return ApiResponse.error(
          message: 'Error al cargar tiendas',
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

  // Crear nueva tienda
  Future<ApiResponse<TiendaModel>> createTienda(Map<String, dynamic> tiendaData) async {
    try {
      final response = await _apiClient.post(
        ApiConfig.tiendas,
        data: tiendaData,
      );

      if (response.statusCode == 200) {
        final tienda = TiendaModel.fromJson(response.data);
        return ApiResponse.success(tienda);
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

  // Obtener métricas del dashboard para una tienda específica
  Future<ApiResponse<DashboardMetrics>> getDashboardMetrics(String tiendaId) async {
    try {
      // Simulamos métricas por ahora - luego las obtendrás de tus endpoints reales
      final metrics = DashboardMetrics(
        ventasTotales: 1250000.0,
        productosEnStock: 45,
        ventasHoy: 12,
        deudasActivas: 3,
      );

      return ApiResponse.success(metrics);
    } catch (e) {
      return ApiResponse.error(
        message: 'Error al cargar métricas: $e',
        statusCode: 500,
      );
    }
  }

  // Métodos auxiliares
  String _extractErrorMessage(dynamic responseData) {
    if (responseData == null) return 'Error desconocido';
    if (responseData is String) return responseData;
    if (responseData is Map<String, dynamic>) {
      return responseData['message'] ?? 'Error en la operación';
    }
    return 'Error en la operación';
  }

  String _handleDioError(DioException e) {
    if (e.response?.statusCode == 401) return 'No autorizado';
    if (e.response?.statusCode == 500) return 'Error interno del servidor';
    return 'Error de conexión';
  }
}
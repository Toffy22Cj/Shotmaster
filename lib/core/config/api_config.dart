// lib/core/config/api_config.dart
class ApiConfig {
  static const String baseUrl = 'https://proyectodeaula.onrender.com';
  static const String apiVersion = '/api';

  static String get baseApiUrl => '$baseUrl$apiVersion';

  // Auth endpoints
  static const String login = '/auth/login';
  static const String register = '/register'; // Este endpoint existe

  // ✅ AGREGAR ENDPOINT COMPLETO PARA REGISTRO
  static String get registerDirect => '$baseUrl/register';

  // Tiendas endpoints
  static const String tiendas = '/tiendas';

  // Productos endpoints
  static const String productos = '/productos';
  static String productosPorTienda(String tiendaId) => '/productos/tienda/$tiendaId/todos';

  // Ventas endpoints
  static String ventasMensuales(String tiendaId) => '/ventas/tienda/$tiendaId/mensuales';
  static String ultimasVentas(String tiendaId) => '/ventas/tienda/$tiendaId/ultimas';

  // Deudas endpoints
  static String deudasPorTienda(String tiendaId) => '/deudas/tienda/$tiendaId';

  // Timeouts
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;
}
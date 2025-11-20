// lib/features/dashboard/models/dashboard_metrics.dart
class DashboardMetrics {
  final double ventasTotales;
  final int productosEnStock;
  final int ventasHoy;
  final int deudasActivas;

  DashboardMetrics({
    required this.ventasTotales,
    required this.productosEnStock,
    required this.ventasHoy,
    required this.deudasActivas,
  });

  factory DashboardMetrics.initial() {
    return DashboardMetrics(
      ventasTotales: 0.0,
      productosEnStock: 0,
      ventasHoy: 0,
      deudasActivas: 0,
    );
  }
}
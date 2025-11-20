import 'package:flutter/material.dart';
import '/core/themes/colors.dart';
import '../../models/dashboard_metrics.dart';

class MetricsCard extends StatelessWidget {
  final DashboardMetrics metrics;

  const MetricsCard({super.key, required this.metrics});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Resumen General',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Métricas de tu tienda',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withOpacity(0.9),
                ),
              ),
              const SizedBox(height: 20),

              // Grid de métricas
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildMetricItem(
                    context,
                    'Ventas Totales',
                    '\$${metrics.ventasTotales.toStringAsFixed(0)}',
                    Icons.attach_money,
                  ),
                  _buildMetricItem(
                    context,
                    'Productos en Stock',
                    metrics.productosEnStock.toString(),
                    Icons.inventory_2,
                  ),
                  _buildMetricItem(
                    context,
                    'Ventas Hoy',
                    metrics.ventasHoy.toString(),
                    Icons.today,
                  ),
                  _buildMetricItem(
                    context,
                    'Deudas Activas',
                    metrics.deudasActivas.toString(),
                    Icons.credit_card,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricItem(
      BuildContext context,
      String title,
      String value,
      IconData icon,
      ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.white.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }
}
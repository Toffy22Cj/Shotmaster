// lib/features/dashboard/bloc/dashboard_state.dart
import 'package:equatable/equatable.dart';
import '../models/tienda_model.dart';
import '../models/dashboard_metrics.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final List<TiendaModel> tiendas;
  final TiendaModel? selectedTienda;
  final DashboardMetrics? metrics;
  final bool metricsLoading;

  const DashboardLoaded({
    required this.tiendas,
    this.selectedTienda,
    this.metrics,
    this.metricsLoading = false,
  });

  DashboardLoaded copyWith({
    List<TiendaModel>? tiendas,
    TiendaModel? selectedTienda,
    DashboardMetrics? metrics,
    bool? metricsLoading,
  }) {
    return DashboardLoaded(
      tiendas: tiendas ?? this.tiendas,
      selectedTienda: selectedTienda ?? this.selectedTienda,
      metrics: metrics ?? this.metrics,
      metricsLoading: metricsLoading ?? this.metricsLoading,
    );
  }

  @override
  List<Object> get props => [tiendas, metricsLoading];
}

class DashboardError extends DashboardState {
  final String message;

  const DashboardError(this.message);

  @override
  List<Object> get props => [message];
}
import 'package:flutter_bloc/flutter_bloc.dart';
import '../repositories/dashboard_repository.dart';
import '../models/tienda_model.dart';
import '../models/dashboard_metrics.dart';
import 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final DashboardRepository dashboardRepository;

  DashboardCubit({required this.dashboardRepository}) : super(DashboardInitial());

  // Cargar tiendas del usuario
  Future<void> loadTiendas() async {
    emit(DashboardLoading());

    final response = await dashboardRepository.getTiendas();

    if (response.success && response.data != null) {
      emit(DashboardLoaded(
        tiendas: response.data!,
        selectedTienda: response.data!.isNotEmpty ? response.data!.first : null,
      ));
    } else {
      emit(DashboardError(response.message ?? 'Error al cargar tiendas'));
    }
  }

  // Crear nueva tienda
  Future<void> createTienda(Map<String, dynamic> tiendaData) async {
    emit(DashboardLoading());

    final response = await dashboardRepository.createTienda(tiendaData);

    if (response.success && response.data != null) {
      // Recargar la lista de tiendas
      await loadTiendas();
    } else {
      emit(DashboardError(response.message ?? 'Error al crear tienda'));
    }
  }

  // Seleccionar tienda
  void selectTienda(TiendaModel tienda) {
    if (state is DashboardLoaded) {
      final currentState = state as DashboardLoaded;
      emit(currentState.copyWith(selectedTienda: tienda));
    }
  }

  // Cargar métricas de la tienda seleccionada
  Future<void> loadMetrics(String tiendaId) async {
    if (state is DashboardLoaded) {
      final currentState = state as DashboardLoaded;
      emit(currentState.copyWith(metricsLoading: true));

      final response = await dashboardRepository.getDashboardMetrics(tiendaId);

      if (response.success && response.data != null) {
        emit(currentState.copyWith(
          metrics: response.data!,
          metricsLoading: false,
        ));
      } else {
        emit(currentState.copyWith(
          metricsLoading: false,
        ));
      }
    }
  }

  // Limpiar error
  void clearError() {
    if (state is DashboardError) {
      emit(DashboardInitial());
    }
  }
}
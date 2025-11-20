import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/utils/storage_util.dart';
import 'features/auth/bloc/auth_cubit.dart';
import 'features/auth/repositories/auth_repository.dart';
import 'features/dashboard/bloc/dashboard_cubit.dart';
import 'features/dashboard/repositories/dashboard_repository.dart';
import 'core/network/api_client.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageUtil.init();

  // VERIFICAR ESTADO ACTUAL
  final token = StorageUtil.getToken();
  final userData = StorageUtil.getUserData();

  print('🔐 INICIO DE APP:');
  print('   - Token: ${token != null ? "PRESENTE" : "AUSENTE"}');
  print('   - UserData: ${userData != null ? "PRESENTE" : "AUSENTE"}');

  // SOLO limpiar si quieres forzar login
  // await StorageUtil.removeToken();
  // await StorageUtil.removeUserData();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<ApiClient>(
          create: (context) => ApiClient(),
        ),
        RepositoryProvider<AuthRepository>(
          create: (context) => AuthRepository(
            apiClient: context.read<ApiClient>(),
          ),
        ),
        RepositoryProvider<DashboardRepository>(
          create: (context) => DashboardRepository(
            apiClient: context.read<ApiClient>(),
          ),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthCubit>(
            create: (context) => AuthCubit(
              authRepository: context.read<AuthRepository>(),
            )..checkAuthStatus(),
          ),
          BlocProvider<DashboardCubit>(
            create: (context) => DashboardCubit(
              dashboardRepository: context.read<DashboardRepository>(),
            ),
          ),
        ],
        child: const ShopMasterApp(),
      ),
    );
  }
}
// lib/routes/app_router.dart - VERSIÓN DEFINITIVA
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/dashboard/screens/dashboard_screen.dart';
import '../features/auth/bloc/auth_cubit.dart';
import '../features/auth/bloc/auth_state.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> _rootNavigatorKey =
  GlobalKey<NavigatorState>();

  static GoRouter get router => _router;

  static final _router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    routes: [
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/dashboard',
        name: 'dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
    ],
    initialLocation: '/',
    redirect: (context, state) {
      // Obtener el estado de autenticación del BLoC
      final authState = context.read<AuthCubit>().state;
      final isLoginRoute = state.matchedLocation == '/login';

      print('🔄 Router Redirect:');
      print('   - Ruta: ${state.matchedLocation}');
      print('   - Auth State: ${authState.runtimeType}');

      // Si está autenticado y trata de ir a login → dashboard
      if (authState is AuthAuthenticated && isLoginRoute) {
        print('   ✅ Autenticado → dashboard');
        return '/dashboard';
      }

      // Si NO está autenticado y NO está en login → login
      if (authState is! AuthAuthenticated && !isLoginRoute) {
        print('   🔐 No autenticado → login');
        return '/login';
      }

      // En otros casos, no redirigir
      print('   ➡️ Manteniendo ruta actual');
      return null;
    },
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Página no encontrada',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'La ruta ${state.uri} no existe',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go('/dashboard'),
              child: const Text('Ir al Dashboard'),
            ),
          ],
        ),
      ),
    ),
  );
}
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/storage_util.dart';
import '../repositories/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository authRepository;

  AuthCubit({required this.authRepository}) : super(AuthInitial());

  Future<void> login(String email, String password) async {
    emit(AuthLoading());

    final response = await authRepository.login(
      email: email,
      password: password,
    );

    if (response.success && response.data != null) {
      await authRepository.saveUserDataAfterLogin(email, response.data!.token);

      emit(AuthAuthenticated(
        token: response.data!.token,
        userEmail: email,
      ));
    } else {
      emit(AuthError(response.message ?? 'Error desconocido'));
    }
  }

// En lib/features/auth/bloc/auth_cubit.dart - ACTUALIZAR register:
  Future<void> register(String name, String email, String password) async {
    emit(AuthLoading());

    final response = await authRepository.register(
      name: name,
      email: email,
      password: password,
    );

    if (response.success && response.data != null) {
      final registerResponse = response.data!;

      print('✅ Registro exitoso: ${registerResponse.message}');

      // Si el registro incluye token, guardar datos y autenticar automáticamente
      if (registerResponse.token != null && registerResponse.token!.isNotEmpty) {
        await authRepository.saveUserDataAfterLogin(email, registerResponse.token!);

        emit(AuthAuthenticated(
          token: registerResponse.token!,
          userEmail: email,
          user: registerResponse.user,
        ));
      } else {
        // ✅ REGISTRO EXITOSO PERO SIN TOKEN - Mostrar éxito y redirigir a login
        print('📝 Registro exitoso, redirigiendo a login...');
        emit(AuthUnauthenticated());

        // Opcional: Mostrar mensaje de éxito
        // ScaffoldMessenger.of(context).showSnackBar(...);
      }
    } else {
      print('❌ Error en registro: ${response.message}');
      emit(AuthError(response.message ?? 'Error en el registro'));
    }
  }

  Future<void> logout() async {
    await authRepository.clearUserData();
    emit(AuthUnauthenticated());
  }

  Future<void> checkAuthStatus() async {
    final token = StorageUtil.getToken();

    if (token != null && token.isNotEmpty) {
      final isValid = await authRepository.hasValidToken();

      if (isValid) {
        emit(AuthAuthenticated(token: token, userEmail: ''));
      } else {
        await authRepository.clearUserData();
        emit(AuthUnauthenticated());
      }
    } else {
      emit(AuthUnauthenticated());
    }
  }

  void clearError() {
    if (state is AuthError) {
      emit(AuthUnauthenticated());
    }
  }
}
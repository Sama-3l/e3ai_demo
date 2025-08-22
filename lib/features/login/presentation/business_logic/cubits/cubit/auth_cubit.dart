import 'package:e3ai/features/login/domain/services/auth_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthService _authService;

  AuthCubit(this._authService) : super(AuthInitial());

  Future<void> checkAuthStatus() async {
    emit(AuthLoading());
    final isLoggedIn = _authService.isLoggedIn();
    if (isLoggedIn) {
      emit(AuthAuthenticated());
    } else {
      emit(AuthUnauthenticated());
    }
  }

  Future<void> signInWithGoogle() async {
    emit(AuthLoading());
    final userCredential = await _authService.signInWithGoogle();
    if (userCredential != null) {
      emit(AuthAuthenticated());
    } else {
      emit(AuthUnauthenticated());
    }
  }

  Future<void> signInWithApple() async {
    emit(AuthAuthenticated());
  }

  Future<void> signInWithEmailPassword(String email, String password) async {
    emit(AuthLoading());
    final userCredential = await _authService.signInWithEmailPassword(
      email,
      password,
    );
    if (userCredential != null) {
      emit(AuthAuthenticated());
    } else {
      emit(AuthUnauthenticated());
    }
  }

  Future<void> signOut() async {
    await _authService.signOut();
    emit(AuthUnauthenticated());
  }
}

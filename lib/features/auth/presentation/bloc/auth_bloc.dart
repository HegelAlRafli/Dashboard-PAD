import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dashboard_pad/features/auth/domain/use_cases/login_use_case.dart';
import 'auth_event_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({required LoginUseCase loginUseCase})
      : _loginUseCase = loginUseCase,
        super(const AuthInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
  }

  final LoginUseCase _loginUseCase;

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    final user = await _loginUseCase(event.username, event.password);

    if (user != null) {
      emit(AuthSuccess(user));
    } else {
      emit(const AuthFailure('Username atau password salah'));
    }
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/auth_repository.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository _authRepository;

  LoginBloc(this._authRepository) : super(const LoginState()) {
    on<LoginHydrated>(_onHydrated);
    on<LoginPhoneChanged>(_onPhoneChanged);
    on<LoginPasswordChanged>(_onPasswordChanged);
    on<LoginTogglePasswordVisibility>(_onTogglePasswordVisibility);
    on<LoginToggleRememberMe>(_onToggleRememberMe);
    on<LoginSubmitted>(_onSubmitted);
  }

  void _onHydrated(LoginHydrated event, Emitter<LoginState> emit) {
    emit(state.copyWith(
      phone: event.phone ?? state.phone,
      password: event.password ?? state.password,
    ));
  }

  void _onPhoneChanged(LoginPhoneChanged event, Emitter<LoginState> emit) {
    emit(state.copyWith(phone: event.phone, clearError: true));
  }

  void _onPasswordChanged(LoginPasswordChanged event, Emitter<LoginState> emit) {
    emit(state.copyWith(password: event.password, clearError: true));
  }

  void _onTogglePasswordVisibility(
      LoginTogglePasswordVisibility event, Emitter<LoginState> emit) {
    emit(state.copyWith(showPassword: !state.showPassword));
  }

  void _onToggleRememberMe(LoginToggleRememberMe event, Emitter<LoginState> emit) {
    emit(state.copyWith(rememberMe: !state.rememberMe));
  }

  Future<void> _onSubmitted(
      LoginSubmitted event, Emitter<LoginState> emit) async {
    emit(state.copyWith(submitting: true, clearError: true));

    final errorMsg = await _authRepository.login(state.phone, state.password);

    emit(state.copyWith(
      submitting: false,
      errorMessage: errorMsg,
      isSuccess: errorMsg == null,
    ));
  }
}

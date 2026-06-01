import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/login_state.dart';
import '../domain/auth_repository.dart';

final loginControllerProvider =
    StateNotifierProvider.autoDispose<LoginController, LoginState>(
  (ref) => LoginController(ref.read(authRepositoryProvider)),
);

class LoginController extends StateNotifier<LoginState> {
  final AuthRepository _authRepository;
  
  LoginController(this._authRepository) : super(const LoginState());

  void hydrate({String? phone, String? pwd}) {
    state = state.copyWith(
      phone: phone ?? state.phone,
      password: pwd ?? state.password,
    );
  }

  void setPhone(String v) => state = state.copyWith(phone: v, clearError: true);
  void setPassword(String v) => state = state.copyWith(password: v, clearError: true);
  void togglePassword() =>
      state = state.copyWith(showPassword: !state.showPassword);
  void toggleRemember() =>
      state = state.copyWith(rememberMe: !state.rememberMe);

  Future<bool> submit() async {
    state = state.copyWith(submitting: true, clearError: true);
    
    final errorMsg = await _authRepository.login(state.phone, state.password);
    
    if (mounted) {
      state = state.copyWith(
        submitting: false,
        errorMessage: errorMsg,
      );
    }
    
    return errorMsg == null; // return true if success
  }
}

import 'package:equatable/equatable.dart';

class LoginState extends Equatable {
  final String phone;
  final String password;
  final bool showPassword;
  final bool rememberMe;
  final bool submitting;
  final String? errorMessage;
  final bool isSuccess;

  const LoginState({
    this.phone = '84385018488',
    this.password = 'Test@123',
    this.showPassword = false,
    this.rememberMe = true,
    this.submitting = false,
    this.errorMessage,
    this.isSuccess = false,
  });

  LoginState copyWith({
    String? phone,
    String? password,
    bool? showPassword,
    bool? rememberMe,
    bool? submitting,
    String? errorMessage,
    bool clearError = false,
    bool? isSuccess,
  }) {
    return LoginState(
      phone: phone ?? this.phone,
      password: password ?? this.password,
      showPassword: showPassword ?? this.showPassword,
      rememberMe: rememberMe ?? this.rememberMe,
      submitting: submitting ?? this.submitting,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }

  @override
  List<Object?> get props => [
        phone,
        password,
        showPassword,
        rememberMe,
        submitting,
        errorMessage,
        isSuccess,
      ];
}

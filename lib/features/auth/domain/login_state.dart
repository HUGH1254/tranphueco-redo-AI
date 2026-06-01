class LoginState {
  final String phone;
  final String password;
  final bool showPassword;
  final bool rememberMe;
  final bool submitting;
  final String? errorMessage;
  
  const LoginState({
    this.phone = '84385018488',
    this.password = 'Test@123',
    this.showPassword = false,
    this.rememberMe = true,
    this.submitting = false,
    this.errorMessage,
  });

  LoginState copyWith({
    String? phone,
    String? password,
    bool? showPassword,
    bool? rememberMe,
    bool? submitting,
    String? errorMessage,
    bool clearError = false,
  }) =>
      LoginState(
        phone: phone ?? this.phone,
        password: password ?? this.password,
        showPassword: showPassword ?? this.showPassword,
        rememberMe: rememberMe ?? this.rememberMe,
        submitting: submitting ?? this.submitting,
        errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      );
}

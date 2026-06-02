import 'package:equatable/equatable.dart';

abstract class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object?> get props => [];
}

class LoginHydrated extends LoginEvent {
  final String? phone;
  final String? password;

  const LoginHydrated({this.phone, this.password});

  @override
  List<Object?> get props => [phone, password];
}

class LoginPhoneChanged extends LoginEvent {
  final String phone;
  const LoginPhoneChanged(this.phone);

  @override
  List<Object?> get props => [phone];
}

class LoginPasswordChanged extends LoginEvent {
  final String password;
  const LoginPasswordChanged(this.password);

  @override
  List<Object?> get props => [password];
}

class LoginTogglePasswordVisibility extends LoginEvent {}

class LoginToggleRememberMe extends LoginEvent {}

class LoginSubmitted extends LoginEvent {}

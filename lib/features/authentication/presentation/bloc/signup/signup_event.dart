import 'package:equatable/equatable.dart';

abstract class SignupEvent extends Equatable {
  const SignupEvent();
  @override
  List<Object?> get props => [];
}

class NameChanged extends SignupEvent {
  final String name;
  const NameChanged(this.name);
  @override
  List<Object?> get props => [name];
}

class PhoneChanged extends SignupEvent {
  final String phone;
  const PhoneChanged(this.phone);
  @override
  List<Object?> get props => [phone];
}

class PasswordChanged extends SignupEvent {
  final String password;
  const PasswordChanged(this.password);
  @override
  List<Object?> get props => [password];
}

class ConfirmPasswordChanged extends SignupEvent {
  final String confirmPassword;
  const ConfirmPasswordChanged(this.confirmPassword);
  @override
  List<Object?> get props => [confirmPassword];
}

class SignupSubmitted extends SignupEvent {
  const SignupSubmitted();

  @override
  List<Object?> get props => [];
}


class RevealPassword extends SignupEvent {
  final bool revealPassword;
  const RevealPassword(this.revealPassword);
  @override
  List<Object?> get props => [revealPassword];
}

class RevealConfirmPassword extends SignupEvent {
  final bool revealConfirmPassword;
  const RevealConfirmPassword(this.revealConfirmPassword);
  @override
  List<Object?> get props => [revealConfirmPassword];
}
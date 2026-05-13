import 'package:equatable/equatable.dart';

class SignupErrors extends Equatable {
  final String? name;
  final String? phone;
  final String? password;
  final String? confirmPassword;

  const SignupErrors({
    this.name,
    this.phone,
    this.password,
    this.confirmPassword,
  });

  bool get hasErrors =>
      name != null ||
      phone != null ||
      password != null ||
      confirmPassword != null;

  SignupErrors copyWith({
    Object? name = _unset,
    Object? phone = _unset,
    Object? password = _unset,
    Object? confirmPassword = _unset,
  }) {
    return SignupErrors(
      name: name == _unset ? this.name : name as String?,
      phone: phone == _unset ? this.phone : phone as String?,
      password: password == _unset ? this.password : password as String?,
      confirmPassword: confirmPassword == _unset
          ? this.confirmPassword
          : confirmPassword as String?,
    );
  }

  static const _unset = Object();
  static const empty = SignupErrors();

  @override
  List<Object?> get props => [name, phone, password, confirmPassword];
}

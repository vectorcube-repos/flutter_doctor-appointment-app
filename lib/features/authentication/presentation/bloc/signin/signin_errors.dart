import 'package:equatable/equatable.dart';

class SigninErrors extends Equatable {
  final String? phone;
  final String? password;

  const SigninErrors({this.phone, this.password});

  bool get hasErrors => phone != null || password != null;

  SigninErrors copyWith({
    Object? phone = _unset,
    Object? password = _unset,
  }) {
    return SigninErrors(
      phone: phone == _unset ? this.phone : phone as String?,
      password: password == _unset ? this.password : password as String?,
    );
  }

  static const _unset = Object();
  static const empty = SigninErrors();

  @override
  List<Object?> get props => [phone, password];
}

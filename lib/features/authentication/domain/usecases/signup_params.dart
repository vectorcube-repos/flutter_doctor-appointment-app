import '../value_objects/name.dart';
import '../value_objects/phone.dart';
import '../value_objects/confirmed_password.dart';

class SignupParams {
  final Name name;
  final Phone phone;
  final ConfirmedPassword password;

  const SignupParams({
    required this.name,
    required this.phone,
    required this.password,
  });
}

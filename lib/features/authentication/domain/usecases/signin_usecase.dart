import 'package:doctor_appointment_app/core/usecases/usecase.dart';
import 'package:doctor_appointment_app/core/utils/typedef.dart';
import 'package:doctor_appointment_app/features/authentication/domain/entities/user.dart';
import 'package:doctor_appointment_app/features/authentication/domain/repositories/auth_repository.dart';
import 'package:doctor_appointment_app/features/authentication/domain/value_objects/phone.dart';
import 'package:doctor_appointment_app/features/authentication/domain/value_objects/password.dart';

class SigninUseCase implements UseCase<User, SigninParams> {
  final AuthRepository repository;
  
  SigninUseCase(this.repository);
  
  @override
  ResultFuture<User> call(SigninParams params) async {
    return repository.login(params.phone.value, params.password.value);
  }
}

class SigninParams {
  final Phone phone;
  final Password password;
  
  const SigninParams({
    required this.phone,
    required this.password,
  });
}


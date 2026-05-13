import 'package:doctor_appointment_app/core/usecases/usecase.dart';
import 'package:doctor_appointment_app/core/utils/typedef.dart';
import 'package:doctor_appointment_app/features/authentication/domain/entities/user.dart';
import 'package:doctor_appointment_app/features/authentication/domain/repositories/auth_repository.dart';
import 'package:doctor_appointment_app/features/authentication/domain/usecases/signup_params.dart';

class SignupUseCase implements UseCase<User, SignupParams> {
  final AuthRepository repository;

  SignupUseCase(this.repository);
  
  @override
  ResultFuture<User> call(SignupParams params) async {
    return repository.signup(params.name.value, params.phone.value, params.password.password.value,);
  }
}



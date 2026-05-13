import 'package:doctor_appointment_app/core/utils/typedef.dart';
import 'package:doctor_appointment_app/features/authentication/domain/entities/user.dart';

abstract class AuthRepository {
  ResultFuture<User> signup(String name, String phone, String password);

  ResultFuture<User> login(String phone, String password);

  ResultFuture<void> logout();

  Future<User?> getUser();

  Future<void> clearSession();
}

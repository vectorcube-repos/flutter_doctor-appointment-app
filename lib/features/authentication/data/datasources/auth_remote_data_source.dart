import 'package:doctor_appointment_app/core/services/network/dio_client.dart';
import 'package:doctor_appointment_app/core/utils/typedef.dart';
import 'package:doctor_appointment_app/features/authentication/data/models/user_model.dart';

/// Remote data source for authentication operations.
///
/// Returns [UserModel] (data layer) which will be converted to [User] entity
/// by the repository (domain layer).
///
abstract class AuthRemoteDataSource {
  /// Sign up a new user with name, phone, and password.
  /// Returns [UserModel] with user data and auth token.
  ResultFuture<UserModel> signup(String name, String phone, String password);

  /// Log in an existing user with phone and password.
  /// Returns [UserModel] with user data and auth token.
  ResultFuture<UserModel> login(String phone, String password);

  /// Log out the current user.
  /// Invalidates the auth token on the server.
  ResultFuture<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient _dioClient;

  AuthRemoteDataSourceImpl(this._dioClient);

  @override
  ResultFuture<UserModel> signup(String name, String phone, String password) {
    return _dioClient.post(
      '/register',
      data: {'name': name, 'phone': phone, 'password': password},
      parser: (data) => UserModel.fromApiJson(data),
    );
  }

  @override
  ResultFuture<UserModel> login(String phone, String password) {
    return _dioClient.post(
      '/login',
      data: {'phone': phone, 'password': password},
      parser: (data) => UserModel.fromApiJson(data),
    );
  }

  @override
  ResultFuture<void> logout() {
    return _dioClient.post<void>('/logout', parser: (_) {});
  }
}

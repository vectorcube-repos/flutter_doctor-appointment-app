import 'package:doctor_appointment_app/core/utils/typedef.dart';

abstract class UseCase<T, Params> {
  ResultFuture<T> call(Params params);
}

import 'package:fpdart/fpdart.dart';
import 'package:doctor_appointment_app/core/errors/failure.dart';

typedef ResultFuture<T> = Future<Either<Failure, T>>;

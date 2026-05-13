import 'package:doctor_appointment_app/core/utils/typedef.dart';
import 'package:doctor_appointment_app/features/my_appointments/domain/entities/appointment.dart';
import 'package:doctor_appointment_app/features/my_appointments/domain/repositories/appointments_repository.dart';
import 'package:doctor_appointment_app/features/my_appointments/data/datasources/appointments_remote_data_source.dart';

class AppointmentsRepositoryImpl implements AppointmentsRepository {
  final AppointmentsRemoteDataSource remoteDataSource;

  AppointmentsRepositoryImpl(this.remoteDataSource);

  @override
  ResultFuture<List<Appointment>> getAppointments() async {
    final result = await remoteDataSource.getAppointments();
    return result.map((response) => List<Appointment>.from(response.appointments));
  }
}

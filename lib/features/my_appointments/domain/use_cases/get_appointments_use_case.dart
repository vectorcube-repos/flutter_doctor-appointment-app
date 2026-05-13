import 'package:doctor_appointment_app/core/utils/typedef.dart';
import 'package:doctor_appointment_app/features/my_appointments/domain/entities/appointment.dart';
import 'package:doctor_appointment_app/features/my_appointments/domain/repositories/appointments_repository.dart';

class GetAppointmentsUseCase {
  final AppointmentsRepository repository;

  GetAppointmentsUseCase(this.repository);

  ResultFuture<List<Appointment>> call() => repository.getAppointments();
}

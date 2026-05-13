import 'package:doctor_appointment_app/core/utils/typedef.dart';
import 'package:doctor_appointment_app/features/my_appointments/domain/entities/appointment.dart';

abstract class AppointmentsRepository {
  ResultFuture<List<Appointment>> getAppointments();
}

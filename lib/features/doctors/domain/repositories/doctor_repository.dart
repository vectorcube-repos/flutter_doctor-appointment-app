import 'package:doctor_appointment_app/core/utils/typedef.dart';
import 'package:doctor_appointment_app/features/doctors/domain/entities/doctor_availability.dart';
import 'package:doctor_appointment_app/features/doctors/domain/entities/doctors_page_data.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/book_appointment_params.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/get_doctor_slots_params.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/get_doctors_params.dart';

abstract class DoctorRepository {
  ResultFuture<DoctorsPageData> getDoctors(GetDoctorsParams params);
  ResultFuture<DoctorAvailability> getDoctorSlots(GetDoctorSlotsParams params);
  ResultFuture<void> bookAppointment(BookAppointmentParams params);
}

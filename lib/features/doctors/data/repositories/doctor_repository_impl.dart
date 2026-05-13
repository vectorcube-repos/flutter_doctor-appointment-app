import 'package:doctor_appointment_app/core/utils/typedef.dart';
import 'package:doctor_appointment_app/features/doctors/data/datasources/doctor_remote_data_source.dart';
import 'package:doctor_appointment_app/features/doctors/domain/entities/doctor_availability.dart';
import 'package:doctor_appointment_app/features/doctors/domain/entities/doctors_page_data.dart';
import 'package:doctor_appointment_app/features/doctors/domain/repositories/doctor_repository.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/book_appointment_params.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/get_doctor_slots_params.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/get_doctors_params.dart';

class DoctorRepositoryImpl implements DoctorRepository {
  final DoctorRemoteDataSource doctorRemoteDataSource;

  DoctorRepositoryImpl(this.doctorRemoteDataSource);

  @override
  ResultFuture<DoctorsPageData> getDoctors(GetDoctorsParams params) async {
    final result = await doctorRemoteDataSource.getDoctors(params);
    return result.map(
      (response) => DoctorsPageData(doctors: response.doctors),
    );
  }

  @override
  ResultFuture<DoctorAvailability> getDoctorSlots(
    GetDoctorSlotsParams params,
  ) async {
    final result = await doctorRemoteDataSource.getDoctorSlots(params);
    return result.map((data) => data);
  }

  @override
  ResultFuture<void> bookAppointment(BookAppointmentParams params) async {
    return doctorRemoteDataSource.bookAppointment(params);
  }
}

import 'package:doctor_appointment_app/core/usecases/usecase.dart';
import 'package:doctor_appointment_app/core/utils/typedef.dart';
import 'package:doctor_appointment_app/features/doctors/domain/entities/doctor_availability.dart';
import 'package:doctor_appointment_app/features/doctors/domain/repositories/doctor_repository.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/get_doctor_slots_params.dart';

class GetDoctorSlotsUseCase
    implements UseCase<DoctorAvailability, GetDoctorSlotsParams> {
  final DoctorRepository doctorRepository;

  GetDoctorSlotsUseCase(this.doctorRepository);

  @override
  ResultFuture<DoctorAvailability> call(GetDoctorSlotsParams params) async {
    return doctorRepository.getDoctorSlots(params);
  }
}

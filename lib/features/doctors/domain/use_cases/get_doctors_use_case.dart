import 'package:doctor_appointment_app/core/usecases/usecase.dart';
import 'package:doctor_appointment_app/core/utils/typedef.dart';
import 'package:doctor_appointment_app/features/doctors/domain/entities/doctors_page_data.dart';
import 'package:doctor_appointment_app/features/doctors/domain/repositories/doctor_repository.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/get_doctors_params.dart';

class GetDoctorsUseCase
    implements UseCase<DoctorsPageData, GetDoctorsParams> {
  final DoctorRepository doctorRepository;

  GetDoctorsUseCase(this.doctorRepository);

  @override
  ResultFuture<DoctorsPageData> call(GetDoctorsParams params) async {
    return await doctorRepository.getDoctors(params);
  }
}


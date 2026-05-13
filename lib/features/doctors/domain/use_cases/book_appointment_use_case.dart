import 'package:doctor_appointment_app/core/usecases/usecase.dart';
import 'package:doctor_appointment_app/core/utils/typedef.dart';
import 'package:doctor_appointment_app/features/doctors/domain/repositories/doctor_repository.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/book_appointment_params.dart';

class BookAppointmentUseCase implements UseCase<void, BookAppointmentParams> {
  final DoctorRepository doctorRepository;

  BookAppointmentUseCase(this.doctorRepository);

  @override
  ResultFuture<void> call(BookAppointmentParams params) async {
    return doctorRepository.bookAppointment(params);
  }
}

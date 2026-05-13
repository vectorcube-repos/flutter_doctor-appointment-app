import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:doctor_appointment_app/core/entities/doctor.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/get_doctors_params.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/get_doctors_use_case.dart';

part 'doctors_event.dart';
part 'doctors_state.dart';

class DoctorsBloc extends Bloc<DoctorsEvent, DoctorsState> {
  final GetDoctorsUseCase getDoctorsUseCase;

  DoctorsBloc(this.getDoctorsUseCase) : super(DoctorsInitial()) {
    on<GetDoctorsEvent>(_onGetDoctors);
  }

  Future<void> _onGetDoctors(
    GetDoctorsEvent event,
    Emitter<DoctorsState> emit,
  ) async {
    emit(DoctorsLoading());

    final result = await getDoctorsUseCase(const GetDoctorsParams());

    result.fold(
      (failure) => emit(DoctorsLoadingFailure(
          message: failure.message ?? 'An unknown error occurred')),
      (data) => emit(DoctorsLoaded(doctors: data.doctors)),
    );
  }
}

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:doctor_appointment_app/features/my_appointments/domain/entities/appointment.dart';
import 'package:doctor_appointment_app/features/my_appointments/domain/use_cases/get_appointments_use_case.dart';

part 'appointments_event.dart';
part 'appointments_state.dart';

class AppointmentsBloc extends Bloc<AppointmentsEvent, AppointmentsState> {
  final GetAppointmentsUseCase getAppointmentsUseCase;

  AppointmentsBloc(this.getAppointmentsUseCase) : super(const AppointmentsInitial()) {
    on<AppointmentsFetchRequested>(_onFetchRequested);
    on<AppointmentsRefreshRequested>(_onRefreshRequested);
  }

  Future<void> _onFetchRequested(
    AppointmentsFetchRequested event,
    Emitter<AppointmentsState> emit,
  ) async {
    emit(const AppointmentsLoading());
    await _fetchAndEmit(emit);
  }

  Future<void> _onRefreshRequested(
    AppointmentsRefreshRequested event,
    Emitter<AppointmentsState> emit,
  ) async {
    if (state is! AppointmentsLoaded) {
      emit(const AppointmentsLoading());
    }
    await _fetchAndEmit(emit);
  }

  Future<void> _fetchAndEmit(Emitter<AppointmentsState> emit) async {
    final result = await getAppointmentsUseCase();
    result.fold(
      (failure) => emit(AppointmentsFailure(
        message: failure.message ?? 'Failed to load appointments',
      )),
      (list) => emit(AppointmentsLoaded(appointments: list)),
    );
  }
}

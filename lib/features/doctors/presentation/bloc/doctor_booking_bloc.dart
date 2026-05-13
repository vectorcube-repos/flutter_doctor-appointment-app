import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:doctor_appointment_app/core/errors/failure.dart';
import 'package:doctor_appointment_app/features/doctors/domain/entities/doctor_availability.dart';
import 'package:doctor_appointment_app/features/doctors/domain/entities/doctor_slot.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/book_appointment_params.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/book_appointment_use_case.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/get_doctor_slots_params.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/get_doctor_slots_use_case.dart';

part 'doctor_booking_event.dart';
part 'doctor_booking_state.dart';

class DoctorBookingBloc extends Bloc<DoctorBookingEvent, DoctorBookingState> {
  final GetDoctorSlotsUseCase getDoctorSlotsUseCase;
  final BookAppointmentUseCase bookAppointmentUseCase;

  DoctorBookingBloc(this.getDoctorSlotsUseCase, this.bookAppointmentUseCase)
    : super(DoctorBookingState.initial()) {
    on<DoctorBookingStarted>(_onStarted);
    on<DoctorBookingDateChanged>(_onDateChanged);
    on<DoctorBookingSlotSelected>(_onSlotSelected);
    on<DoctorBookingSubmitted>(_onSubmitted);
    on<DoctorBookingMessageCleared>(_onMessageCleared);
    on<DoctorBookingSubmissionHandled>(_onSubmissionHandled);
  }

  Future<void> _onStarted(
    DoctorBookingStarted event,
    Emitter<DoctorBookingState> emit,
  ) async {
    final options = _buildDateOptions();
    final selectedDate = options.isNotEmpty
        ? options.first
        : state.selectedDate;

    emit(
      state.copyWith(
        doctorId: event.doctorId,
        doctorRating: event.doctorRating,
        doctorTotalReviews: event.doctorTotalReviews,
        dateOptions: options,
        selectedDate: selectedDate,
        clearSelectedSlot: true,
        clearMessage: true,
        bookingCompleted: false,
      ),
    );

    await _loadSlots(
      emit,
      doctorId: event.doctorId,
      date: selectedDate,
      showLoading: true,
    );
  }

  Future<void> _onDateChanged(
    DoctorBookingDateChanged event,
    Emitter<DoctorBookingState> emit,
  ) async {
    emit(
      state.copyWith(
        selectedDate: DateTime(
          event.date.year,
          event.date.month,
          event.date.day,
        ),
        clearSelectedSlot: true,
        clearMessage: true,
      ),
    );

    await _loadSlots(
      emit,
      doctorId: state.doctorId,
      date: event.date,
      showLoading: true,
    );
  }

  void _onSlotSelected(
    DoctorBookingSlotSelected event,
    Emitter<DoctorBookingState> emit,
  ) {
    final slot = _findSlotByKey(state.slots, event.slotKey);
    if (slot == null || !slot.available) return;
    emit(state.copyWith(selectedSlotKey: event.slotKey, clearMessage: true));
  }

  Future<void> _onSubmitted(
    DoctorBookingSubmitted event,
    Emitter<DoctorBookingState> emit,
  ) async {
    final selectedSlot = state.selectedSlot;
    if (selectedSlot == null || !selectedSlot.available) {
      emit(
        state.copyWith(
          message: 'Please select an available time slot.',
          bookingCompleted: false,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        isBooking: true,
        clearMessage: true,
        bookingCompleted: false,
      ),
    );

    final params = BookAppointmentParams(
      doctorId: state.doctorId,
      date: _toApiDate(state.selectedDate),
      startTime: selectedSlot.startTime,
      endTime: selectedSlot.endTime,
    );

    final result = await bookAppointmentUseCase(params);

    await result.fold(
      (failure) async {
        final message = _mapBookingFailureMessage(failure);
        emit(
          state.copyWith(
            isBooking: false,
            message: message,
            bookingCompleted: false,
          ),
        );

        if (failure is ApiFailure && failure.statusCode == 422) {
          await _loadSlots(
            emit,
            doctorId: state.doctorId,
            date: state.selectedDate,
            showLoading: false,
          );
        }
      },
      (_) async {
        emit(
          state.copyWith(
            isBooking: false,
            bookingCompleted: true,
            clearMessage: true,
          ),
        );
      },
    );
  }

  void _onMessageCleared(
    DoctorBookingMessageCleared event,
    Emitter<DoctorBookingState> emit,
  ) {
    emit(state.copyWith(clearMessage: true));
  }

  void _onSubmissionHandled(
    DoctorBookingSubmissionHandled event,
    Emitter<DoctorBookingState> emit,
  ) {
    emit(state.copyWith(bookingCompleted: false));
  }

  Future<void> _loadSlots(
    Emitter<DoctorBookingState> emit, {
    required int doctorId,
    required DateTime date,
    required bool showLoading,
  }) async {
    if (doctorId <= 0) {
      emit(
        state.copyWith(
          isLoadingSlots: false,
          message: 'Invalid doctor selected.',
        ),
      );
      return;
    }

    if (showLoading) {
      emit(state.copyWith(isLoadingSlots: true, clearMessage: true));
    }

    final result = await getDoctorSlotsUseCase(
      GetDoctorSlotsParams(doctorId: doctorId, date: _toApiDate(date)),
    );

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            isLoadingSlots: false,
            message: failure.message ?? 'Failed to load slots.',
            clearSelectedSlot: true,
          ),
        );
      },
      (availability) {
        final firstAvailableSlot = availability.slots
            .where((slot) => slot.available)
            .firstOrNull;

        emit(
          state.copyWith(
            isLoadingSlots: false,
            availability: availability,
            selectedSlotKey: firstAvailableSlot == null
                ? null
                : _slotKey(firstAvailableSlot),
            clearMessage: true,
          ),
        );
      },
    );
  }

  List<DateTime> _buildDateOptions() {
    final today = DateTime.now();
    final start = DateTime(today.year, today.month, today.day);
    return List.generate(7, (index) => start.add(Duration(days: index)));
  }

  String _toApiDate(DateTime date) {
    final yyyy = date.year.toString().padLeft(4, '0');
    final mm = date.month.toString().padLeft(2, '0');
    final dd = date.day.toString().padLeft(2, '0');
    return '$yyyy-$mm-$dd';
  }

  String _mapBookingFailureMessage(Failure failure) {
    if (failure is ApiFailure && failure.statusCode == 422) {
      final apiMessage = failure.message?.trim();
      if (apiMessage != null && apiMessage.isNotEmpty) {
        return apiMessage;
      }
      return 'This slot is already booked.';
    }

    return failure.message ?? 'Failed to book appointment.';
  }

  String _slotKey(DoctorSlot slot) => '${slot.startTime}_${slot.endTime}';

  DoctorSlot? _findSlotByKey(List<DoctorSlot> slots, String key) {
    for (final slot in slots) {
      if (_slotKey(slot) == key) return slot;
    }
    return null;
  }
}

extension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}

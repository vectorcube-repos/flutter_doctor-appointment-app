part of 'doctor_booking_bloc.dart';

sealed class DoctorBookingEvent extends Equatable {
  const DoctorBookingEvent();

  @override
  List<Object?> get props => [];
}

final class DoctorBookingStarted extends DoctorBookingEvent {
  final int doctorId;
  final double? doctorRating;
  final int? doctorTotalReviews;

  const DoctorBookingStarted({
    required this.doctorId,
    this.doctorRating,
    this.doctorTotalReviews,
  });

  @override
  List<Object?> get props => [doctorId, doctorRating, doctorTotalReviews];
}

final class DoctorBookingDateChanged extends DoctorBookingEvent {
  final DateTime date;

  const DoctorBookingDateChanged(this.date);

  @override
  List<Object?> get props => [date];
}

final class DoctorBookingSlotSelected extends DoctorBookingEvent {
  final String slotKey;

  const DoctorBookingSlotSelected(this.slotKey);

  @override
  List<Object?> get props => [slotKey];
}

final class DoctorBookingSubmitted extends DoctorBookingEvent {
  const DoctorBookingSubmitted();
}

final class DoctorBookingMessageCleared extends DoctorBookingEvent {
  const DoctorBookingMessageCleared();
}

final class DoctorBookingSubmissionHandled extends DoctorBookingEvent {
  const DoctorBookingSubmissionHandled();
}

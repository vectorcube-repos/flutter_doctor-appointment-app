part of 'doctor_booking_bloc.dart';

final class DoctorBookingState extends Equatable {
  final int doctorId;
  final List<DateTime> dateOptions;
  final DateTime selectedDate;
  final DoctorAvailability? availability;
  final double? doctorRating;
  final int? doctorTotalReviews;
  final String? selectedSlotKey;
  final bool isLoadingSlots;
  final bool isBooking;
  final String? message;
  final bool bookingCompleted;

  const DoctorBookingState({
    this.doctorId = 0,
    this.dateOptions = const [],
    required this.selectedDate,
    this.availability,
    this.doctorRating,
    this.doctorTotalReviews,
    this.selectedSlotKey,
    this.isLoadingSlots = false,
    this.isBooking = false,
    this.message,
    this.bookingCompleted = false,
  });

  /// Rating from availability (API) or from initial navigation.
  double? get effectiveRating =>
      availability?.doctorRating ?? doctorRating;

  /// Total reviews from availability (API) or from initial navigation.
  int? get effectiveTotalReviews =>
      availability?.doctorTotalReviews ?? doctorTotalReviews;

  factory DoctorBookingState.initial() {
    final today = DateTime.now();
    return DoctorBookingState(
      selectedDate: DateTime(today.year, today.month, today.day),
    );
  }

  List<DoctorSlot> get slots => availability?.slots ?? const [];

  DoctorSlot? get selectedSlot {
    if (selectedSlotKey == null) return null;
    for (final slot in slots) {
      final key = '${slot.startTime}_${slot.endTime}';
      if (key == selectedSlotKey) return slot;
    }
    return null;
  }

  DoctorBookingState copyWith({
    int? doctorId,
    List<DateTime>? dateOptions,
    DateTime? selectedDate,
    DoctorAvailability? availability,
    bool clearAvailability = false,
    double? doctorRating,
    int? doctorTotalReviews,
    String? selectedSlotKey,
    bool clearSelectedSlot = false,
    bool? isLoadingSlots,
    bool? isBooking,
    String? message,
    bool clearMessage = false,
    bool? bookingCompleted,
  }) {
    return DoctorBookingState(
      doctorId: doctorId ?? this.doctorId,
      dateOptions: dateOptions ?? this.dateOptions,
      selectedDate: selectedDate ?? this.selectedDate,
      availability: clearAvailability
          ? null
          : (availability ?? this.availability),
      doctorRating: doctorRating ?? this.doctorRating,
      doctorTotalReviews: doctorTotalReviews ?? this.doctorTotalReviews,
      selectedSlotKey: clearSelectedSlot
          ? null
          : (selectedSlotKey ?? this.selectedSlotKey),
      isLoadingSlots: isLoadingSlots ?? this.isLoadingSlots,
      isBooking: isBooking ?? this.isBooking,
      message: clearMessage ? null : (message ?? this.message),
      bookingCompleted: bookingCompleted ?? this.bookingCompleted,
    );
  }

  @override
  List<Object?> get props => [
    doctorId,
    dateOptions,
    selectedDate,
    availability,
    doctorRating,
    doctorTotalReviews,
    selectedSlotKey,
    isLoadingSlots,
    isBooking,
    message,
    bookingCompleted,
  ];
}

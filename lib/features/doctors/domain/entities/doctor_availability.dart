import 'package:equatable/equatable.dart';
import 'package:doctor_appointment_app/features/doctors/domain/entities/doctor_slot.dart';

class DoctorAvailability extends Equatable {
  final int doctorId;
  final String doctorName;
  final String doctorPhone;
  final String doctorPhoto;
  final String? doctorSpeciality;
  final bool isDoctorActive;
  final double? doctorRating;
  final int? doctorTotalReviews;
  final List<DoctorSlot> slots;

  const DoctorAvailability({
    required this.doctorId,
    required this.doctorName,
    required this.doctorPhone,
    required this.doctorPhoto,
    required this.doctorSpeciality,
    required this.isDoctorActive,
    this.doctorRating,
    this.doctorTotalReviews,
    required this.slots,
  });

  @override
  List<Object?> get props => [
    doctorId,
    doctorName,
    doctorPhone,
    doctorPhoto,
    doctorSpeciality,
    isDoctorActive,
    doctorRating,
    doctorTotalReviews,
    slots,
  ];
}

import 'package:doctor_appointment_app/features/doctors/data/models/doctor_model.dart';
import 'package:doctor_appointment_app/features/doctors/data/models/doctor_slot_model.dart';
import 'package:doctor_appointment_app/features/doctors/domain/entities/doctor_availability.dart';

class DoctorAvailabilityModel extends DoctorAvailability {
  const DoctorAvailabilityModel({
    required super.doctorId,
    required super.doctorName,
    required super.doctorPhone,
    required super.doctorPhoto,
    required super.doctorSpeciality,
    required super.isDoctorActive,
    super.doctorRating,
    super.doctorTotalReviews,
    required super.slots,
  });

  factory DoctorAvailabilityModel.fromApiJson(
    Map<String, dynamic> json, {
    String? apiBaseUrl,
  }) {
    final doctorMap = json['doctor'] is Map<String, dynamic>
        ? json['doctor'] as Map<String, dynamic>
        : const <String, dynamic>{};

    final doctorModel = DoctorModel.fromApiJson(
      doctorMap,
      apiBaseUrl: apiBaseUrl,
    );

    final statusRaw = doctorMap['status'];
    final isDoctorActive = statusRaw is bool
        ? statusRaw
        : statusRaw is num
        ? statusRaw == 1
        : statusRaw?.toString().toLowerCase() == 'true';

    final slotsRaw = json['slots'];
    final slots = slotsRaw is List
        ? slotsRaw
              .whereType<Map<String, dynamic>>()
              .map(DoctorSlotModel.fromApiJson)
              .toList()
        : const <DoctorSlotModel>[];

    return DoctorAvailabilityModel(
      doctorId: doctorModel.id,
      doctorName: doctorModel.name,
      doctorPhone: doctorMap['phone']?.toString() ?? '',
      doctorPhoto: doctorModel.photo,
      doctorSpeciality: doctorModel.department,
      isDoctorActive: isDoctorActive,
      doctorRating: doctorModel.currentReview,
      doctorTotalReviews: doctorModel.totalReviews,
      slots: slots,
    );
  }
}

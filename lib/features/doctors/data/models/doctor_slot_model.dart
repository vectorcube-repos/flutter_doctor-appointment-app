import 'package:doctor_appointment_app/features/doctors/domain/entities/doctor_slot.dart';

class DoctorSlotModel extends DoctorSlot {
  const DoctorSlotModel({
    required super.startTime,
    required super.endTime,
    required super.available,
  });

  factory DoctorSlotModel.fromApiJson(Map<String, dynamic> json) {
    final startTime = json['start_time']?.toString() ?? '';
    final endTime = json['end_time']?.toString() ?? '';
    final availableRaw = json['available'];
    final available = availableRaw is bool
        ? availableRaw
        : availableRaw is num
        ? availableRaw == 1
        : availableRaw?.toString().toLowerCase() == 'true';

    return DoctorSlotModel(
      startTime: startTime,
      endTime: endTime,
      available: available,
    );
  }
}

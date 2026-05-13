import 'package:doctor_appointment_app/features/doctors/data/models/doctor_model.dart';

class DoctorsResponseModel {
  final List<DoctorModel> doctors;

  DoctorsResponseModel({required this.doctors});

  factory DoctorsResponseModel.fromApiJson(
    Map<String, dynamic> json, {
    String? apiBaseUrl,
  }) {
    // json may be the full response (data.data.doctors) or the payload (data.doctors)
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;
    final doctorsRaw = data['doctors'];
    final list = doctorsRaw is List ? doctorsRaw : const <dynamic>[];
    final doctors = list
        .whereType<Map<String, dynamic>>()
        .map((item) => DoctorModel.fromApiJson(item, apiBaseUrl: apiBaseUrl))
        .toList();

    return DoctorsResponseModel(doctors: doctors);
  }
}

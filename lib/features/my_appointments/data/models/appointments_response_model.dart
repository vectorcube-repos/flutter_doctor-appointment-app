import 'package:doctor_appointment_app/features/my_appointments/data/models/appointment_model.dart';

class AppointmentsResponseModel {
  final List<AppointmentModel> appointments;

  const AppointmentsResponseModel({required this.appointments});

  factory AppointmentsResponseModel.fromApiJson(
    Map<String, dynamic> json, {
    String? apiBaseUrl,
  }) {
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;
    final raw = data['appointments'];
    final list = raw is List ? raw : const <dynamic>[];
    final appointments = list
        .whereType<Map<String, dynamic>>()
        .map((e) => AppointmentModel.fromApiJson(e, apiBaseUrl: apiBaseUrl))
        .toList();
    return AppointmentsResponseModel(appointments: appointments);
  }
}

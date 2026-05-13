import 'package:doctor_appointment_app/features/my_appointments/domain/entities/appointment.dart';

class AppointmentModel extends Appointment {
  const AppointmentModel({
    required super.id,
    required super.doctorId,
    required super.doctorName,
    required super.doctorPhone,
    required super.doctorSpeciality,
    required super.doctorPhoto,
    super.patientId,
    super.patientName,
    super.patientPhone,
    required super.date,
    required super.startTime,
    required super.endTime,
    required super.status,
    super.notes,
    super.createdAt,
  });

  static int _parseInt(dynamic value, {int fallback = 0}) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? fallback;
  }

  static String _string(dynamic value, [String fallback = '']) {
    if (value == null) return fallback;
    final s = value.toString().trim();
    return s.isEmpty ? fallback : s;
  }

  static String _resolvePhotoUrl(String rawUrl, String? apiBaseUrl) {
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty) return '';

    final photoUri = Uri.tryParse(trimmed);
    if (photoUri == null) return trimmed;

    final baseUri = Uri.tryParse(apiBaseUrl ?? '');
    if (baseUri != null &&
        baseUri.hasScheme &&
        baseUri.host.isNotEmpty &&
        photoUri.hasScheme &&
        photoUri.host.isNotEmpty &&
        photoUri.host.endsWith('.test')) {
      final normalized = Uri(
        scheme: baseUri.scheme,
        host: baseUri.host,
        port: baseUri.hasPort ? baseUri.port : null,
        path: photoUri.path,
        query: photoUri.hasQuery ? photoUri.query : null,
      );
      return normalized.toString();
    }
    return trimmed;
  }

  factory AppointmentModel.fromApiJson(
    Map<String, dynamic> json, {
    String? apiBaseUrl,
  }) {
    final id = _parseInt(json['id']);
    final doctorId = _parseInt(json['doctor_id']);

    final doctorRaw = json['doctor'];
    final doctorMap = doctorRaw is Map<String, dynamic> ? doctorRaw : const <String, dynamic>{};
    final doctorName = _string(doctorMap['name'], 'Unknown');
    final doctorPhone = _string(doctorMap['phone'], '');
    final doctorSpeciality = _string(
      doctorMap['speciality'] ?? doctorMap['specialty'],
      '',
    );
    final rawPhoto = _string(doctorMap['photo']);
    final doctorPhoto = rawPhoto.isEmpty
        ? ''
        : _resolvePhotoUrl(rawPhoto, apiBaseUrl);

    final patientRaw = json['patient'];
    final patientMap = patientRaw is Map<String, dynamic> ? patientRaw : const <String, dynamic>{};
    final patientId = patientMap.isNotEmpty ? _parseInt(patientMap['id']) : null;
    final patientName = patientMap.isNotEmpty ? _string(patientMap['name']) : null;
    final patientPhone = patientMap.isNotEmpty ? _string(patientMap['phone']) : null;

    final date = _string(json['date'], '');
    final startTime = _string(json['start_time'], '');
    final endTime = _string(json['end_time'], '');
    final status = _string(json['status'], 'pending');
    final notes = json['notes'] != null ? _string(json['notes']) : null;
    final createdAt = json['created_at'] != null ? _string(json['created_at']) : null;

    return AppointmentModel(
      id: id,
      doctorId: doctorId,
      doctorName: doctorName,
      doctorPhone: doctorPhone,
      doctorSpeciality: doctorSpeciality,
      doctorPhoto: doctorPhoto,
      patientId: patientId,
      patientName: patientName,
      patientPhone: patientPhone,
      date: date,
      startTime: startTime,
      endTime: endTime,
      status: status,
      notes: notes,
      createdAt: createdAt,
    );
  }
}

import 'package:equatable/equatable.dart';

/// Domain entity for a single appointment.
class Appointment extends Equatable {
  final int id;
  final int doctorId;
  final String doctorName;
  final String doctorPhone;
  final String doctorSpeciality;
  final String doctorPhoto;
  final int? patientId;
  final String? patientName;
  final String? patientPhone;
  final String date;
  final String startTime;
  final String endTime;
  final String status;
  final String? notes;
  final String? createdAt;

  const Appointment({
    required this.id,
    required this.doctorId,
    required this.doctorName,
    required this.doctorPhone,
    required this.doctorSpeciality,
    required this.doctorPhoto,
    this.patientId,
    this.patientName,
    this.patientPhone,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.status,
    this.notes,
    this.createdAt,
  });

  /// Display label for time range (e.g. "09:00 AM – 09:30 AM").
  String get timeLabel => '$startTime – $endTime';

  /// True if status is completed (case-insensitive).
  bool get isCompleted =>
      status.trim().toLowerCase() == 'completed';

  @override
  List<Object?> get props => [
        id,
        doctorId,
        doctorName,
        doctorPhone,
        doctorSpeciality,
        doctorPhoto,
        patientId,
        patientName,
        patientPhone,
        date,
        startTime,
        endTime,
        status,
        notes,
        createdAt,
      ];
}

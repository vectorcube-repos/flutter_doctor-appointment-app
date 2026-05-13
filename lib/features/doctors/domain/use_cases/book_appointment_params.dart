import 'package:equatable/equatable.dart';

class BookAppointmentParams extends Equatable {
  final int doctorId;
  final String date;
  final String startTime;
  final String endTime;

  const BookAppointmentParams({
    required this.doctorId,
    required this.date,
    required this.startTime,
    required this.endTime,
  });

  Map<String, dynamic> toJson() {
    return {
      'doctor_id': doctorId,
      'date': date,
      'start_time': startTime,
      'end_time': endTime,
    };
  }

  @override
  List<Object?> get props => [doctorId, date, startTime, endTime];
}

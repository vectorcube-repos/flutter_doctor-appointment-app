import 'package:equatable/equatable.dart';

class GetDoctorSlotsParams extends Equatable {
  final int doctorId;
  final String date;

  const GetDoctorSlotsParams({required this.doctorId, required this.date});

  @override
  List<Object?> get props => [doctorId, date];
}

import 'package:equatable/equatable.dart';

class DoctorSlot extends Equatable {
  final String startTime;
  final String endTime;
  final bool available;

  const DoctorSlot({
    required this.startTime,
    required this.endTime,
    required this.available,
  });

  @override
  List<Object?> get props => [startTime, endTime, available];
}

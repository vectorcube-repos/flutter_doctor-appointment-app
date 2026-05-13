import 'package:equatable/equatable.dart';
import 'package:doctor_appointment_app/core/entities/doctor.dart';

/// Domain entity holding the list of doctors from the API.
class DoctorsPageData extends Equatable {
  final List<Doctor> doctors;

  const DoctorsPageData({required this.doctors});

  @override
  List<Object?> get props => [doctors];
}

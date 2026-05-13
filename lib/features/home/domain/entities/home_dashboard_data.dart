import 'package:equatable/equatable.dart';
import 'package:doctor_appointment_app/features/home/domain/entities/department.dart';
import 'package:doctor_appointment_app/features/home/domain/entities/doctor.dart';
import 'package:doctor_appointment_app/features/home/domain/entities/home_banner.dart';

class HomeDashboardData extends Equatable {
  final List<Doctor> doctors;
  final List<Department> departments;
  final HomeBanner? banner;

  const HomeDashboardData({
    this.doctors = const [],
    this.departments = const [],
    this.banner,
  });

  @override
  List<Object?> get props => [doctors, departments, banner];
}

import 'package:doctor_appointment_app/features/home/domain/entities/department.dart';

class DepartmentModel extends Department {
  const DepartmentModel({
    required super.name,
    super.icon,
  });

  factory DepartmentModel.fromApiJson(Map<String, dynamic> json) {
    final name = json['name'] is String ? json['name'] as String : '';
    final icon = json['icon'] is String ? json['icon'] as String : null;

    return DepartmentModel(
      name: name,
      icon: icon,
    );
  }
}

import 'package:doctor_appointment_app/features/home/data/models/department_model.dart';
import 'package:doctor_appointment_app/features/home/data/models/doctor_model.dart';
import 'package:doctor_appointment_app/features/home/domain/entities/home_banner.dart';
import 'package:doctor_appointment_app/features/home/domain/entities/home_dashboard_data.dart';

class HomeDashboardModel extends HomeDashboardData {
  const HomeDashboardModel({super.doctors, super.departments, super.banner});

  static HomeBanner? _parseBanner(Object? raw) {
    if (raw is! Map<String, dynamic>) return null;
    final title = (raw['title'] ?? '').toString().trim();
    final subtitle = (raw['subtitle'] ?? '').toString().trim();
    final image = (raw['image'] ?? '').toString().trim();
    return HomeBanner(title: title, subTitle: subtitle, imageUrl: image);
  }

  factory HomeDashboardModel.fromApiJson(Map<String, dynamic> json) {
    final payload = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;

    List<T> parseList<T>(Object? raw, T Function(Map<String, dynamic>) parser) {
      if (raw is! List) return const [];
      return raw.whereType<Map<String, dynamic>>().map(parser).toList();
    }

    // API returns "specialities" (with this spelling); fall back to "departments" for compatibility
    final specialitiesRaw = payload['specialities'] ?? payload['departments'];
    return HomeDashboardModel(
      doctors: parseList(payload['doctors'], DoctorModel.fromApiJson),
      departments: parseList(specialitiesRaw, DepartmentModel.fromApiJson),
      banner: _parseBanner(payload['banner']),
    );
  }
}

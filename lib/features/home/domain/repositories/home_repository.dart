import 'package:doctor_appointment_app/core/utils/typedef.dart';
import 'package:doctor_appointment_app/features/home/domain/entities/home_dashboard_data.dart';

abstract class HomeRepository {
  ResultFuture<HomeDashboardData> getHomeDashboard();
}

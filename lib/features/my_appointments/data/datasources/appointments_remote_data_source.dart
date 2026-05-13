import 'package:doctor_appointment_app/core/services/network/dio_client.dart';
import 'package:doctor_appointment_app/core/utils/typedef.dart';
import 'package:doctor_appointment_app/features/my_appointments/data/models/appointments_response_model.dart';

abstract class AppointmentsRemoteDataSource {
  ResultFuture<AppointmentsResponseModel> getAppointments();
}

class AppointmentsRemoteDataSourceImpl implements AppointmentsRemoteDataSource {
  final DioClient _dioClient;

  AppointmentsRemoteDataSourceImpl(this._dioClient);

  @override
  ResultFuture<AppointmentsResponseModel> getAppointments() {
    return _dioClient.get<AppointmentsResponseModel>(
      '/appointments',
      parser: (data) {
        if (data is! Map<String, dynamic>) {
          throw FormatException(
            'Expected object response, got: ${data.runtimeType}',
          );
        }
        final status = data['status'];
        if (status == false) {
          final message = data['message']?.toString();
          throw FormatException(message ?? 'Failed to fetch appointments');
        }
        final payload = data['data'] is Map<String, dynamic>
            ? data['data'] as Map<String, dynamic>
            : data;
        return AppointmentsResponseModel.fromApiJson(
          {'data': payload},
          apiBaseUrl: _dioClient.dio.options.baseUrl,
        );
      },
    );
  }
}

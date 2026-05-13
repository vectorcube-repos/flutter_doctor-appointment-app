import 'package:doctor_appointment_app/core/services/network/dio_client.dart';
import 'package:doctor_appointment_app/core/utils/typedef.dart';
import 'package:doctor_appointment_app/features/doctors/data/models/doctor_availability_model.dart';
import 'package:doctor_appointment_app/features/doctors/data/models/doctors_response_model.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/book_appointment_params.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/get_doctor_slots_params.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/get_doctors_params.dart';

abstract class DoctorRemoteDataSource {
  ResultFuture<DoctorsResponseModel> getDoctors(GetDoctorsParams params);
  ResultFuture<DoctorAvailabilityModel> getDoctorSlots(
    GetDoctorSlotsParams params,
  );
  ResultFuture<void> bookAppointment(BookAppointmentParams params);
}

class DoctorRemoteDataSourceImpl implements DoctorRemoteDataSource {
  final DioClient _dioClient;

  DoctorRemoteDataSourceImpl(this._dioClient);

  @override
  ResultFuture<DoctorsResponseModel> getDoctors(GetDoctorsParams _) {
    return _dioClient.get<DoctorsResponseModel>(
      '/doctors',
      parser: (data) {
        if (data is! Map<String, dynamic>) {
          throw FormatException(
            'Expected object response, got: ${data.runtimeType}',
          );
        }

        final status = data['status'];
        if (status == false) {
          final message = data['message']?.toString();
          throw FormatException(message ?? 'Failed to fetch doctors');
        }

        final payload = data['data'] is Map<String, dynamic>
            ? data['data'] as Map<String, dynamic>
            : data;
        return DoctorsResponseModel.fromApiJson(
          payload,
          apiBaseUrl: _dioClient.dio.options.baseUrl,
        );
      },
    );
  }

  @override
  ResultFuture<DoctorAvailabilityModel> getDoctorSlots(
    GetDoctorSlotsParams params,
  ) {
    return _dioClient.get<DoctorAvailabilityModel>(
      '/doctors/${params.doctorId}/slots',
      queryParameters: {'date': params.date},
      parser: (data) {
        if (data is! Map<String, dynamic>) {
          throw FormatException(
            'Expected object response, got: ${data.runtimeType}',
          );
        }

        final status = data['status'];
        if (status == false) {
          final message = data['message']?.toString();
          throw FormatException(message ?? 'Failed to fetch slots');
        }

        final payload = data['data'] is Map<String, dynamic>
            ? data['data'] as Map<String, dynamic>
            : data;

        return DoctorAvailabilityModel.fromApiJson(
          payload,
          apiBaseUrl: _dioClient.dio.options.baseUrl,
        );
      },
    );
  }

  @override
  ResultFuture<void> bookAppointment(BookAppointmentParams params) {
    return _dioClient.post<void>(
      '/appointments',
      data: params.toJson(),
      parser: (_) {},
    );
  }
}

import 'package:doctor_appointment_app/features/home/domain/entities/doctor.dart';

class DoctorModel extends Doctor {
  const DoctorModel({
    required super.id,
    required super.name,
    required super.phone,
    required super.photo,
    required super.department,
    required super.currentReview,
    required super.totalReviews,
  });

  factory DoctorModel.fromApiJson(Map<String, dynamic> json) {
    final idRaw = json['id'];
    int id = idRaw is int
        ? idRaw
        : (idRaw != null ? int.tryParse(idRaw.toString()) ?? 0 : 0);
    if (id == 0) {
      final n = json['name'] is String ? json['name'] as String : '';
      final p = json['phone'] is String ? json['phone'] as String : '';
      id = (n.hashCode * 31 + p.hashCode).abs() % 0x7FFFFFFF;
      if (id == 0) id = 1;
    }

    final name = json['name'] is String ? json['name'] as String : '';
    final phone = json['phone'] is String ? json['phone'] as String : '';
    final photo = json['photo'] is String ? json['photo'] as String : '';
    final department = json['department'] is String
        ? json['department'] as String
        : json['speciality'] is String
        ? json['speciality'] as String
        : json['specialty'] is String
        ? json['specialty'] as String
        : '';

    final currentReviewRaw = json['current_review'];
    final currentReview = currentReviewRaw is num
        ? currentReviewRaw.toDouble()
        : (double.tryParse(currentReviewRaw?.toString() ?? '') ?? 0.0);

    final totalReviewsRaw = json['total_reviews'];
    final totalReviews = totalReviewsRaw is int
        ? totalReviewsRaw
        : int.tryParse(totalReviewsRaw?.toString() ?? '') ?? 0;

    return DoctorModel(
      id: id,
      name: name,
      phone: phone,
      photo: photo,
      department: department,
      currentReview: currentReview,
      totalReviews: totalReviews,
    );
  }
}

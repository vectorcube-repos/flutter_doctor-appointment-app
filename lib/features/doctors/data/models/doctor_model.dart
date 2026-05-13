import 'package:doctor_appointment_app/core/entities/doctor.dart';

class DoctorModel extends Doctor {
  const DoctorModel({
    required super.id,
    required super.name,
    required super.price,
    required super.photo,
    required super.isFavorite,
    super.department,
    super.currentReview,
    super.totalReviews,
  });

  factory DoctorModel.fromApiJson(
    Map<String, dynamic> json, {
    String? apiBaseUrl,
  }) {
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

    final priceRaw = json['price'] ?? json['consultation_fee'] ?? json['fee'];
    final price = priceRaw != null && (priceRaw is num || priceRaw is String)
        ? (double.tryParse(priceRaw.toString()) ?? 0.0)
        : 0.0;

    final rawPhoto = json['photo'] is String
        ? json['photo'] as String
        : json['avatar'] is String
        ? json['avatar'] as String
        : json['image'] is String
        ? json['image'] as String
        : '';
    final photo = (rawPhoto.isEmpty ? '' : _resolvePhotoUrl(rawPhoto, apiBaseUrl));

    final department = _firstNonEmptyString(json, const [
      'speciality',
      'specialty',
      'department',
    ]);

    final currentReviewRaw = json['current_review'] ?? json['rating'];
    final currentReview = currentReviewRaw is num
        ? currentReviewRaw.toDouble()
        : currentReviewRaw != null
        ? double.tryParse(currentReviewRaw.toString())
        : null;

    final totalReviewsRaw = json['total_reviews'] ?? json['reviews_count'];
    final totalReviews = totalReviewsRaw is int
        ? totalReviewsRaw
        : totalReviewsRaw != null
        ? int.tryParse(totalReviewsRaw.toString())
        : null;

    return DoctorModel(
      id: id,
      name: name,
      price: price.isNaN ? 0.0 : price,
      photo: photo,
      isFavorite: json['is_favorite'] == true,
      department: department,
      currentReview: currentReview,
      totalReviews: totalReviews,
    );
  }

  static String _resolvePhotoUrl(String rawUrl, String? apiBaseUrl) {
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty) return '';

    final photoUri = Uri.tryParse(trimmed);
    if (photoUri == null) return trimmed;

    final baseUri = Uri.tryParse(apiBaseUrl ?? '');

    if (photoUri.hasScheme && photoUri.host.isNotEmpty) {
      final shouldReplaceHost =
          photoUri.host.endsWith('.test') &&
          baseUri != null &&
          baseUri.hasScheme &&
          baseUri.host.isNotEmpty;

      if (!shouldReplaceHost) return trimmed;

      final normalized = Uri(
        scheme: baseUri.scheme,
        host: baseUri.host,
        port: baseUri.hasPort ? baseUri.port : null,
        path: photoUri.path,
        query: photoUri.hasQuery ? photoUri.query : null,
      );
      return normalized.toString();
    }

    if (baseUri == null || !baseUri.hasScheme || baseUri.host.isEmpty) {
      return trimmed;
    }

    final origin = baseUri.hasPort
        ? '${baseUri.scheme}://${baseUri.host}:${baseUri.port}'
        : '${baseUri.scheme}://${baseUri.host}';
    final path = trimmed.startsWith('/') ? trimmed : '/$trimmed';
    return '$origin$path';
  }

  static String? _firstNonEmptyString(
    Map<String, dynamic> json,
    List<String> keys,
  ) {
    for (final key in keys) {
      final value = json[key];
      if (value == null) continue;
      final parsed = value.toString().trim();
      if (parsed.isNotEmpty) return parsed;
    }
    return null;
  }
}

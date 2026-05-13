import 'package:equatable/equatable.dart';

class Doctor extends Equatable {
  final int id;
  final String name;
  final double price;
  final String photo;
  final bool isFavorite;
  /// Doctor specialty/department
  final String? department;
  /// Doctor rating
  final double? currentReview;
  /// Doctor total reviews count
  final int? totalReviews;

  const Doctor({
    required this.id,
    required this.name,
    required this.price,
    required this.photo,
    this.isFavorite = false,
    this.department,
    this.currentReview,
    this.totalReviews,
  });

  @override
  List<Object?> get props => [id, name, price, photo, isFavorite, department, currentReview, totalReviews];
}

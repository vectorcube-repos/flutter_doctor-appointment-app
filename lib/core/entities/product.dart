import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int id;
  final String name;
  final double price;
  final String photo;
  final bool isFavorite;
  /// Doctor specialty/department (when item is a doctor)
  final String? department;
  /// Doctor rating (when item is a doctor)
  final double? currentReview;
  /// Doctor total reviews count (when item is a doctor)
  final int? totalReviews;

  const Product({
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

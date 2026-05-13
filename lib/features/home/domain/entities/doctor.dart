import 'package:equatable/equatable.dart';

class Doctor extends Equatable {
  final int id;
  final String name;
  final String phone;
  final String photo;
  final String department;
  final double currentReview;
  final int totalReviews;

  const Doctor({
    required this.id,
    required this.name,
    required this.phone,
    required this.photo,
    required this.department,
    required this.currentReview,
    required this.totalReviews,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    phone,
    photo,
    department,
    currentReview,
    totalReviews,
  ];
}

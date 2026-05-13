import 'package:equatable/equatable.dart';

class Department extends Equatable {
  final String name;
  final String? icon;

  const Department({
    required this.name,
    this.icon,
  });

  @override
  List<Object?> get props => [name, icon];
}

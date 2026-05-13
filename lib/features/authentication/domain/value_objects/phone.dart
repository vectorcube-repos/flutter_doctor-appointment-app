import 'package:equatable/equatable.dart';
import '../errors/validation_exception.dart';

class Phone extends Equatable {
  /// Matches common phone formats: digits with optional + prefix, spaces, dashes.
  /// E.g. +1234567890, 1234567890, 123-456-7890
  static final _regex = RegExp(r'^\+?[\d\s\-()]{10,20}$');

  final String value;

  Phone(String input)
      : value = input.trim() {
    if (!isValid(value)) {
      throw const InvalidPhoneException();
    }
  }

  static bool isValid(String phone) {
    final digitsOnly = phone.replaceAll(RegExp(r'\D'), '');
    return digitsOnly.length >= 10 && _regex.hasMatch(phone.trim());
  }

  @override
  List<Object?> get props => [value];
}

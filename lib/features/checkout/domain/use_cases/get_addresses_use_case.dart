import 'package:doctor_appointment_app/core/utils/typedef.dart';
import 'package:doctor_appointment_app/features/checkout/domain/entities/address.dart';
import 'package:doctor_appointment_app/features/checkout/domain/repositories/address_repository.dart';

class GetAddressesUseCase {
  final AddressRepository repository;

  GetAddressesUseCase(this.repository);

  ResultFuture<List<Address>> call() => repository.getAddresses();
}

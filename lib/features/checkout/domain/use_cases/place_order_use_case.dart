import 'package:doctor_appointment_app/core/utils/typedef.dart';
import 'package:doctor_appointment_app/features/checkout/domain/entities/order.dart';
import 'package:doctor_appointment_app/features/checkout/domain/repositories/order_repository.dart';

class PlaceOrderUseCase {
  final OrderRepository repository;

  PlaceOrderUseCase(this.repository);

  ResultFuture<Order> call({required int addressId}) =>
      repository.placeOrder(addressId: addressId);
}

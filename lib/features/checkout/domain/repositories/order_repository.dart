import 'package:doctor_appointment_app/core/utils/typedef.dart';
import 'package:doctor_appointment_app/features/checkout/domain/entities/order.dart';

abstract class OrderRepository {
  ResultFuture<Order> placeOrder({required int addressId});
  ResultFuture<void> verifyPayment({
    required int orderId,
    required String razorpayPaymentId,
    required String razorpayOrderId,
    required String razorpaySignature,
  });
}

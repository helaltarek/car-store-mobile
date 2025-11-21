import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/order_entity.dart';

abstract class OrderRepository {
  Future<Either<Failure, List<OrderEntity>>> getUserOrders();
  Future<Either<Failure, OrderEntity>> getOrder(int orderId);
  Future<Either<Failure, OrderEntity>> createOrder({
    required List<int> cartItemIds,
    required String? shippingAddress,
    required String? billingAddress,
    required String paymentMethod,
    required String? notes,
  });
  Future<Either<Failure, OrderEntity>> cancelOrder(int orderId);
  Future<Either<Failure, bool>> trackOrder(int orderId);
}

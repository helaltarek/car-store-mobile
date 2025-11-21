import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/payment_entity.dart';

abstract class PaymentRepository {
  Future<Either<Failure, Map<String, dynamic>>> createPaymentIntent({
    required int orderId,
    required double amount,
    String currency = 'usd',
  });

  Future<Either<Failure, List<PaymentEntity>>> getUserPayments();

  Future<Either<Failure, PaymentEntity>> getPayment(int paymentId);

  Future<Either<Failure, bool>> confirmCashPayment(int orderId);
}

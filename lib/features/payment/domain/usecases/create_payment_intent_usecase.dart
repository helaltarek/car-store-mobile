import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/payment_repository.dart';

class CreatePaymentIntentUseCase implements UseCase<Map<String, dynamic>, CreatePaymentIntentParams> {
  final PaymentRepository repository;

  CreatePaymentIntentUseCase(this.repository);

  @override
  Future<Either<Failure, Map<String, dynamic>>> call(CreatePaymentIntentParams params) async {
    return await repository.createPaymentIntent(
      orderId: params.orderId,
      amount: params.amount,
      currency: params.currency,
    );
  }
}

class CreatePaymentIntentParams extends Equatable {
  final int orderId;
  final double amount;
  final String currency;

  const CreatePaymentIntentParams({
    required this.orderId,
    required this.amount,
    this.currency = 'usd',
  });

  @override
  List<Object?> get props => [orderId, amount, currency];
}

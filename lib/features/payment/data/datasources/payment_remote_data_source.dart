import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/entities/payment_entity.dart';

abstract class PaymentRemoteDataSource {
  Future<Map<String, dynamic>> createPaymentIntent({
    required int orderId,
    required double amount,
    String currency = 'usd',
  });

  Future<List<PaymentEntity>> getUserPayments();

  Future<PaymentEntity> getPayment(int paymentId);

  Future<bool> confirmCashPayment(int orderId);
}

class PaymentRemoteDataSourceImpl implements PaymentRemoteDataSource {
  final ApiClient apiClient;

  PaymentRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<Map<String, dynamic>> createPaymentIntent({
    required int orderId,
    required double amount,
    String currency = 'usd',
  }) async {
    try {
      final response = await apiClient.post('/payments/create-payment-intent', {
        'order_id': orderId,
        'amount': amount,
        'currency': currency,
      });

      final data = response as Map<String, dynamic>;

      if (data['success'] == true) {
        return data['data'] as Map<String, dynamic>;
      } else {
        throw ServerException(data['message'] ?? 'Failed to create payment intent');
      }
    } catch (e) {
      debugPrint('Payment Remote Data Source - createPaymentIntent: $e');
      throw ServerException('Failed to create payment intent: $e');
    }
  }

  @override
  Future<List<PaymentEntity>> getUserPayments() async {
    try {
      final response = await apiClient.get('/payments');
      final data = response as Map<String, dynamic>;

      if (data['success'] == true) {
        final paymentsData = data['data']['data'] as List;
        return paymentsData
            .map((paymentJson) => PaymentEntity.fromJson(paymentJson))
            .toList();
      } else {
        throw ServerException(data['message'] ?? 'Failed to load payments');
      }
    } catch (e) {
      debugPrint('Payment Remote Data Source - getUserPayments: $e');
      throw ServerException('Failed to load payments: $e');
    }
  }

  @override
  Future<PaymentEntity> getPayment(int paymentId) async {
    try {
      final response = await apiClient.get('/payments/$paymentId');
      final data = response as Map<String, dynamic>;

      if (data['success'] == true) {
        return PaymentEntity.fromJson(data['data']);
      } else {
        throw ServerException(data['message'] ?? 'Failed to load payment details');
      }
    } catch (e) {
      debugPrint('Payment Remote Data Source - getPayment: $e');
      throw ServerException('Failed to load payment details: $e');
    }
  }

  @override
  Future<bool> confirmCashPayment(int orderId) async {
    try {
      final response = await apiClient.post('/payments/confirm-cash-payment/$orderId', {});
      final data = response as Map<String, dynamic>;

      if (data['success'] == true) {
        return true;
      } else {
        throw ServerException(data['message'] ?? 'Failed to confirm cash payment');
      }
    } catch (e) {
      debugPrint('Payment Remote Data Source - confirmCashPayment: $e');
      throw ServerException('Failed to confirm cash payment: $e');
    }
  }
}

import 'package:flutter/foundation.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/entities/order_entity.dart';

abstract class OrderRemoteDataSource {
  Future<List<OrderEntity>> getUserOrders();
  Future<OrderEntity> getOrder(int orderId);
  Future<OrderEntity> createOrder({
    required String shippingAddress,
    required String paymentMethod,
    required String? notes,
  });
  Future<OrderEntity> cancelOrder(int orderId);
  Future<Map<String, dynamic>> trackOrder(int orderId);
}

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  final ApiClient apiClient;

  OrderRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<OrderEntity>> getUserOrders() async {
    try {
      final response = await apiClient.get('/orders');
      final data = response as Map<String, dynamic>;

      if (data['success'] == true) {
        final ordersData = data['data']['data'] as List;
        return ordersData
            .map((orderJson) => OrderEntity.fromJson(orderJson))
            .toList();
      } else {
        throw ServerException(data['message'] ?? 'Failed to load orders');
      }
    } catch (e) {
      debugPrint('Order Remote Data Source - getUserOrders: $e');
      throw ServerException('Failed to load orders: $e');
    }
  }

  @override
  Future<OrderEntity> getOrder(int orderId) async {
    try {
      final response = await apiClient.get('/orders/$orderId');
      final data = response as Map<String, dynamic>;

      if (data['success'] == true) {
        return OrderEntity.fromJson(data['data']);
      } else {
        throw ServerException(data['message'] ?? 'Failed to load order details');
      }
    } catch (e) {
      debugPrint('Order Remote Data Source - getOrder: $e');
      throw ServerException('Failed to load order details: $e');
    }
  }

  @override
  Future<OrderEntity> createOrder({
    required String shippingAddress,
    required String paymentMethod,
    required String? notes,
  }) async {
    try {
      final response = await apiClient.post('/orders', {
        'shipping_address': shippingAddress,
        'payment_method': paymentMethod,
        'notes': notes,
      });

      final data = response as Map<String, dynamic>;

      if (data['success'] == true) {
        return OrderEntity.fromJson(data['data']);
      } else {
        throw ServerException(data['message'] ?? 'Failed to create order');
      }
    } catch (e) {
      debugPrint('Order Remote Data Source - createOrder: $e');
      throw ServerException('Failed to create order: $e');
    }
  }

  @override
  Future<OrderEntity> cancelOrder(int orderId) async {
    try {
      final response = await apiClient.delete('/orders/$orderId');
      final data = response as Map<String, dynamic>;

      if (data['success'] == true) {
        return OrderEntity.fromJson(data['data']);
      } else {
        throw ServerException(data['message'] ?? 'Failed to cancel order');
      }
    } catch (e) {
      debugPrint('Order Remote Data Source - cancelOrder: $e');
      throw ServerException('Failed to cancel order: $e');
    }
  }

  @override
  Future<Map<String, dynamic>> trackOrder(int orderId) async {
    try {
      final response = await apiClient.get('/orders/$orderId/track');
      final data = response as Map<String, dynamic>;

      if (data['success'] == true) {
        return data['data'] as Map<String, dynamic>;
      } else {
        throw ServerException(data['message'] ?? 'Failed to track order');
      }
    } catch (e) {
      debugPrint('Order Remote Data Source - trackOrder: $e');
      throw ServerException('Failed to track order: $e');
    }
  }
}

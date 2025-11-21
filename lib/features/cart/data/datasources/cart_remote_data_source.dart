import 'dart:convert';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/cart_item_model.dart';

abstract class CartRemoteDataSource {
  Future<List<CartItemModel>> getCartItems();
  Future<CartItemModel> addToCart(int productId, int quantity);
  Future<CartItemModel> updateCartItem(int cartItemId, int quantity);
  Future<void> removeFromCart(int cartItemId);
  Future<void> clearCart();
  Future<double> getCartTotal();
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  final ApiClient apiClient;

  CartRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<CartItemModel>> getCartItems() async {
    try {
      final response = await apiClient.get('/cart');
      final data = response as Map<String, dynamic>;

      if (data['success'] == true) {
        return (data['data'] as List)
            .map((item) => CartItemModel.fromJson(item))
            .toList();
      } else {
        throw ServerException(data['message'] ?? 'Failed to load cart items');
      }
    } catch (e) {
      throw ServerException('Failed to load cart items: $e');
    }
  }

  @override
  Future<CartItemModel> addToCart(int productId, int quantity) async {
    try {
      final response = await apiClient.post(
        '/cart',
        {
          'product_id': productId,
          'quantity': quantity,
        },
      );
      final data = response as Map<String, dynamic>;

      if (data['success'] == true) {
        return CartItemModel.fromJson(data['data']);
      } else {
        throw ServerException(data['message'] ?? 'Failed to add item to cart');
      }
    } catch (e) {
      throw ServerException('Failed to add item to cart: $e');
    }
  }

  @override
  Future<CartItemModel> updateCartItem(int cartItemId, int quantity) async {
    try {
      final response = await apiClient.put(
        '/cart/$cartItemId',
        {
          'quantity': quantity,
        },
      );
      final data = response as Map<String, dynamic>;

      if (data['success'] == true) {
        return CartItemModel.fromJson(data['data']);
      } else {
        throw ServerException(data['message'] ?? 'Failed to update cart item');
      }
    } catch (e) {
      throw ServerException('Failed to update cart item: $e');
    }
  }

  @override
  Future<void> removeFromCart(int cartItemId) async {
    try {
      final response = await apiClient.delete('/cart/$cartItemId');
      final data = response as Map<String, dynamic>;

      if (data['success'] != true) {
        throw ServerException(
            data['message'] ?? 'Failed to remove item from cart');
      }
    } catch (e) {
      throw ServerException('Failed to remove item from cart: $e');
    }
  }

  @override
  Future<void> clearCart() async {
    try {
      final response = await apiClient.delete('/cart');
      final data = response as Map<String, dynamic>;

      if (data['success'] != true) {
        throw ServerException(data['message'] ?? 'Failed to clear cart');
      }
    } catch (e) {
      throw ServerException('Failed to clear cart: $e');
    }
  }

  @override
  Future<double> getCartTotal() async {
    try {
      final response = await apiClient.get('/cart/total');
      final data = response as Map<String, dynamic>;

      if (data['success'] == true) {
        return double.parse(data['data']['total'].toString());
      } else {
        throw ServerException(data['message'] ?? 'Failed to get cart total');
      }
    } catch (e) {
      throw ServerException('Failed to get cart total: $e');
    }
  }
}

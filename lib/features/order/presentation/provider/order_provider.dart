import 'package:flutter/material.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/order_entity.dart';
import '../../domain/repositories/order_repository.dart';
import '../../domain/usecases/get_user_orders_usecase.dart';

class OrderProvider with ChangeNotifier {
  final GetUserOrdersUseCase getUserOrdersUseCase;
  final OrderRepository orderRepository;

  OrderProvider({
    required this.getUserOrdersUseCase,
    required this.orderRepository,
  });

  // State
  List<OrderEntity> _orders = [];
  bool _isLoading = false;
  bool _isCreatingOrder = false;
  String? _error;

  // Getters
  List<OrderEntity> get orders => _orders;
  bool get isLoading => _isLoading;
  bool get isCreatingOrder => _isCreatingOrder;
  String? get error => _error;

  // Filtered getters
  List<OrderEntity> get pendingOrders =>
      _orders.where((order) => order.isPending).toList();

  List<OrderEntity> get processingOrders =>
      _orders.where((order) => order.isProcessing).toList();

  List<OrderEntity> get shippedOrders =>
      _orders.where((order) => order.isShipped).toList();

  List<OrderEntity> get deliveredOrders =>
      _orders.where((order) => order.isDelivered).toList();

  // Load user orders
  Future<void> loadUserOrders() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await getUserOrdersUseCase(NoParams());

    result.fold(
      (failure) {
        _error = _mapFailureToMessage(failure);
      },
      (orders) {
        _orders = orders;
        _error = null;
      },
    );

    _isLoading = false;
    notifyListeners();
  }

  // Create order with cart items
  Future<OrderEntity?> createOrder({
    required String shippingAddress,
    required String paymentMethod,
    String? notes,
  }) async {
    _isCreatingOrder = true;
    _error = null;
    notifyListeners();

    final result = await orderRepository.createOrder(
      cartItemIds: [], // Backend handles from cart
      shippingAddress: shippingAddress,
      billingAddress: shippingAddress,
      paymentMethod: paymentMethod,
      notes: notes,
    );

    OrderEntity? createdOrder;
    result.fold(
      (failure) {
        _error = _mapFailureToMessage(failure);
        createdOrder = null;
      },
      (order) {
        _orders.insert(0, order); // Add to beginning of list
        _error = null;
        createdOrder = order;
      },
    );

    _isCreatingOrder = false;
    notifyListeners();
    return createdOrder;
  }

  // Cancel order
  Future<bool> cancelOrder(int orderId) async {
    final result = await orderRepository.cancelOrder(orderId);

    return result.fold(
      (failure) {
        _error = _mapFailureToMessage(failure);
        notifyListeners();
        return false;
      },
      (updatedOrder) {
        // Update the order in the list
        final index = _orders.indexWhere((order) => order.id == orderId);
        if (index != -1) {
          _orders[index] = updatedOrder;
        }
        _error = null;
        notifyListeners();
        return true;
      },
    );
  }

  // Get order by ID
  OrderEntity? getOrderById(int orderId) {
    try {
      return _orders.firstWhere((order) => order.id == orderId);
    } catch (e) {
      return null;
    }
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Clear orders (useful when logging out)
  void clearOrders() {
    _orders.clear();
    _error = null;
    notifyListeners();
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) {
      return failure.message;
    } else if (failure is NetworkFailure) {
      return failure.message;
    } else {
      return 'An unexpected error occurred';
    }
  }
}

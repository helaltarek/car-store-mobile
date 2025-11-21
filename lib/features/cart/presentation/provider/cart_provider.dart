import 'package:flutter/material.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/cart_item_entity.dart';
import '../../domain/repositories/cart_repository.dart';
import '../../domain/usecases/get_cart_items_usecase.dart';

class CartProvider with ChangeNotifier {
  final GetCartItemsUseCase getCartItemsUseCase;
  final CartRepository cartRepository;

  CartProvider({
    required this.getCartItemsUseCase,
    required this.cartRepository,
  });

  List<CartItemEntity> _cartItems = [];
  bool _isLoading = false;
  String? _error;

  List<CartItemEntity> get items => _cartItems;
  bool get isLoading => _isLoading;
  String? get error => _error;

  int get itemCount => _cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      _cartItems.fold(0, (sum, item) => sum + item.totalPrice);

  double get tax => subtotal * 0.08; // 8% tax

  double get shipping => subtotal > 100 ? 0 : 10; // Free shipping over $100

  double get total => subtotal + tax + shipping;

  Future<void> loadCartItems() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await getCartItemsUseCase.call();

    result.fold(
      (failure) {
        _error = _mapFailureToMessage(failure);
        _cartItems = [];
      },
      (cartItems) {
        _cartItems = cartItems;
        _error = null;
      },
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addToCart(int productId, int quantity) async {
    final result = await cartRepository.addToCart(
      productId: productId,
      quantity: quantity,
    );

    result.fold(
      (failure) {
        _error = _mapFailureToMessage(failure);
      },
      (cartItem) {
        // Reload cart items to get updated list
        loadCartItems();
      },
    );

    notifyListeners();
  }

  Future<void> updateCartItem(int cartItemId, int quantity) async {
    final result = await cartRepository.updateCartItem(
      cartItemId: cartItemId,
      quantity: quantity,
    );

    result.fold(
      (failure) {
        _error = _mapFailureToMessage(failure);
      },
      (cartItem) {
        // Reload cart items to get updated list
        loadCartItems();
      },
    );

    notifyListeners();
  }

  Future<void> removeFromCart(int cartItemId) async {
    final result = await cartRepository.removeFromCart(cartItemId);

    result.fold(
      (failure) {
        _error = _mapFailureToMessage(failure);
      },
      (success) {
        // Reload cart items to get updated list
        loadCartItems();
      },
    );

    notifyListeners();
  }

  void removeItem(int productId, {Map<String, dynamic>? specifications}) {
    _cartItems.removeWhere(
      (item) =>
          item.product.id == productId &&
          item.specifications.toString() == specifications.toString(),
    );
    notifyListeners();
  }

  void updateQuantity(int productId, int newQuantity,
      {Map<String, dynamic>? specifications}) {
    final index = _cartItems.indexWhere(
      (item) =>
          item.product.id == productId &&
          item.specifications.toString() == specifications.toString(),
    );

    if (index >= 0) {
      if (newQuantity <= 0) {
        _cartItems.removeAt(index);
      } else {
        _cartItems[index] = _cartItems[index].copyWith(quantity: newQuantity);
      }
      notifyListeners();
    }
  }

  Future<void> checkout({
    required String shippingAddress,
    required String billingAddress,
    required String paymentMethod,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // TODO: Implement actual checkout API call
      await Future.delayed(const Duration(seconds: 2)); // Simulate API call

      // Clear cart after successful checkout
      _cartItems.clear();

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  void decrementQuantity(int productId,
      {Map<String, dynamic>? specifications}) {
    final index = _cartItems.indexWhere(
      (item) =>
          item.product.id == productId &&
          item.specifications.toString() == specifications.toString(),
    );

    if (index >= 0) {
      final newQuantity = _cartItems[index].quantity - 1;
      if (newQuantity <= 0) {
        _cartItems.removeAt(index);
      } else {
        _cartItems[index] = _cartItems[index].copyWith(quantity: newQuantity);
      }
      notifyListeners();
    }
  }

  void incrementQuantity(int productId,
      {Map<String, dynamic>? specifications}) {
    final index = _cartItems.indexWhere(
      (item) =>
          item.product.id == productId &&
          item.specifications.toString() == specifications.toString(),
    );

    if (index >= 0) {
      final newQuantity = _cartItems[index].quantity + 1;
      _cartItems[index] = _cartItems[index].copyWith(quantity: newQuantity);
      notifyListeners();
    }
  }

  Future<void> clearCart() async {
    final result = await cartRepository.clearCart();

    result.fold(
      (failure) {
        _error = _mapFailureToMessage(failure);
      },
      (success) {
        _cartItems = [];
      },
    );

    notifyListeners();
  }

  void clearError() {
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

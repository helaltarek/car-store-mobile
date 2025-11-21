import 'package:flutter/material.dart';
import 'package:dartz/dartz.dart';
import '../../../order/presentation/provider/order_provider.dart';
import '../../../cart/presentation/provider/cart_provider.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/payment_entity.dart';
import '../../domain/repositories/payment_repository.dart';
import '../../domain/usecases/create_payment_intent_usecase.dart';
import '../../../../services/payments/stripe_payment_service.dart';

class PaymentProvider with ChangeNotifier {
  final CreatePaymentIntentUseCase createPaymentIntentUseCase;
  final PaymentRepository paymentRepository;
  final StripePaymentService stripeService;
  final CartProvider cartProvider;
  final OrderProvider orderProvider;

  PaymentProvider({
    required this.createPaymentIntentUseCase,
    required this.paymentRepository,
    required this.stripeService,
    required this.cartProvider,
    required this.orderProvider,
  });

  // Payment States
  List<PaymentEntity> _payments = [];
  bool _isLoading = false;
  bool _isProcessingPayment = false;
  String? _error;
  Map<String, dynamic>? _currentPaymentIntent;

  // Getters
  List<PaymentEntity> get payments => _payments;
  bool get isLoading => _isLoading;
  bool get isProcessingPayment => _isProcessingPayment;
  String? get error => _error;
  Map<String, dynamic>? get currentPaymentIntent => _currentPaymentIntent;

  // Processed payments getters
  List<PaymentEntity> get pendingPayments =>
      _payments.where((p) => p.isPending).toList();

  List<PaymentEntity> get completedPayments =>
      _payments.where((p) => p.isCompleted).toList();

  List<PaymentEntity> get failedPayments =>
      _payments.where((p) => p.isFailed).toList();

  // Get total spent by user
  double get totalSpent => _payments
      .where((p) => p.isCompleted)
      .fold(0.0, (sum, payment) => sum + payment.amount);

  // Load user payments
  Future<void> loadUserPayments() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await paymentRepository.getUserPayments();

    result.fold(
      (failure) {
        _error = _mapFailureToMessage(failure);
      },
      (payments) {
        _payments = payments;
        _error = null;
      },
    );

    _isLoading = false;
    notifyListeners();
  }

  // Process Stripe Payment Flow
  Future<bool> processStripePayment({
    required int orderId,
    required double amount,
    String currency = 'usd',
  }) async {
    _isProcessingPayment = true;
    _error = null;
    _currentPaymentIntent = null;
    notifyListeners();

    try {
      // Create payment intent and provide client secret for frontend integration
      final intentResult = await createPaymentIntentUseCase(
        CreatePaymentIntentParams(
          orderId: orderId,
          amount: amount,
          currency: currency,
        ),
      );

      bool success = false;

      intentResult.fold(
        (failure) {
          _error = _mapFailureToMessage(failure);
          success = false;
        },
        (paymentIntentData) {
          _currentPaymentIntent = paymentIntentData;

          // For now, just store the payment intent data
          // Frontend screens can access this data to integrate with Stripe SDK
          _error = null;

          // In a real implementation, you'd integrate with Stripe SDK here
          // For now, we assume the backend handles payment confirmation via webhooks
          success = true;

          // Refresh user payments to get updated status
          loadUserPayments();
        },
      );

      _isProcessingPayment = false;
      notifyListeners();
      return success;

    } catch (e) {
      _error = 'Payment processing failed: $e';
      _isProcessingPayment = false;
      notifyListeners();
      return false;
    }
  }

  // Process Cash on Delivery
  Future<bool> processCashOnDelivery(int orderId) async {
    _isProcessingPayment = true;
    _error = null;
    notifyListeners();

    final result = await paymentRepository.confirmCashPayment(orderId);

    bool success = false;

    result.fold(
      (failure) {
        _error = _mapFailureToMessage(failure);
        success = false;
      },
      (confirmed) {
        if (confirmed) {
          _error = null;
          success = true;
          // Refresh payments list
          loadUserPayments();
        } else {
          _error = 'Cash on delivery confirmation failed';
          success = false;
        }
      },
    );

    _isProcessingPayment = false;
    notifyListeners();
    return success;
  }

  // Complete checkout flow (integrates cart -> order -> payment)
  Future<bool> completeCheckout({
    required String shippingAddress,
    required String paymentMethod,
    String? notes,
  }) async {
    try {
      // Step 1: Create order
      final order = await orderProvider.createOrder(
        shippingAddress: shippingAddress,
        paymentMethod: paymentMethod,
        notes: notes,
      );

      if (order == null) {
        _error = 'Failed to create order';
        notifyListeners();
        return false;
      }

      // Step 2: Process payment based on method
      if (paymentMethod == 'stripe') {
        // Process Stripe payment
        final paymentSuccess = await processStripePayment(
          orderId: order.id,
          amount: order.totalAmount,
        );

        if (paymentSuccess) {
          // Step 3: Clear cart on successful payment
          cartProvider.clearCart();
          _error = null;
          notifyListeners();
          return true;
        } else {
          // Payment failed, but order exists
          _error = 'Payment failed';
          notifyListeners();
          return false;
        }

      } else if (paymentMethod == 'cash_on_delivery') {
        // Process COD
        final codSuccess = await processCashOnDelivery(order.id);

        if (codSuccess) {
          // Clear cart on COD confirmation
          cartProvider.clearCart();
          _error = null;
          notifyListeners();
          return true;
        } else {
          _error = 'Cash on delivery confirmation failed';
          notifyListeners();
          return false;
        }
      }

      _error = 'Unsupported payment method';
      notifyListeners();
      return false;

    } catch (e) {
      _error = 'Checkout failed: $e';
      notifyListeners();
      return false;
    }
  }

  // Clear payment error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Reset payment state
  void resetPaymentState() {
    _currentPaymentIntent = null;
    _error = null;
    _isProcessingPayment = false;
    notifyListeners();
  }

  // Clear all payments (useful when logging out)
  void clearPayments() {
    _payments.clear();
    _currentPaymentIntent = null;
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

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../features/cart/presentation/provider/cart_provider.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';

class ConfirmationScreen extends StatefulWidget {
  final Map<String, dynamic> shippingAddress;
  final Map<String, dynamic> paymentInfo;

  const ConfirmationScreen({
    super.key,
    required this.shippingAddress,
    required this.paymentInfo,
  });

  @override
  State<ConfirmationScreen> createState() => _ConfirmationScreenState();
}

class _ConfirmationScreenState extends State<ConfirmationScreen> {
  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Order Confirmation',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
        ),
        backgroundColor: AppColors.backgroundLight,
        elevation: 0,
        automaticallyImplyLeading: false, // Remove back button
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Summary Header
            Container(
              padding: const EdgeInsets.all(AppDimensions.spacing20),
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppDimensions.radius12),
                border: Border.all(
                  color: AppColors.success.withOpacity(0.3),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    color: AppColors.success,
                    size: 24,
                  ),
                  const SizedBox(width: AppDimensions.spacing12),
                  Expanded(
                    child: Text(
                      'Please review your order details before placing the order.',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.success,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppDimensions.spacing24),

            // Order Items
            Text(
              'Order Items',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing12),

            ...cartProvider.items.map((item) => Container(
                  margin:
                      const EdgeInsets.only(bottom: AppDimensions.spacing12),
                  padding: const EdgeInsets.all(AppDimensions.spacing16),
                  decoration: BoxDecoration(
                    color: AppColors.backgroundLight,
                    borderRadius: BorderRadius.circular(AppDimensions.radius8),
                    border: Border.all(
                      color: AppColors.secondarySilver.withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(AppDimensions.radius8),
                          image: DecorationImage(
                            image: item.product.imageUrl != null &&
                                    item.product.imageUrl!.isNotEmpty
                                ? NetworkImage(item.product.imageUrl!)
                                : const AssetImage(
                                        'assets/images/logo_no_background.png')
                                    as ImageProvider,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppDimensions.spacing12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.product.name,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: AppDimensions.spacing4),
                            Text(
                              'Qty: ${item.quantity}',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '\$${(item.product.price * item.quantity).toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryDark,
                            ),
                      ),
                    ],
                  ),
                )),

            const SizedBox(height: AppDimensions.spacing24),

            // Shipping Address
            Text(
              'Shipping Address',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing12),

            Container(
              padding: const EdgeInsets.all(AppDimensions.spacing16),
              decoration: BoxDecoration(
                color: AppColors.backgroundLight,
                borderRadius: BorderRadius.circular(AppDimensions.radius8),
                border: Border.all(
                  color: AppColors.secondarySilver.withOpacity(0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.shippingAddress['fullName'],
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: AppDimensions.spacing4),
                  Text(
                    widget.shippingAddress['address'],
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Text(
                    '${widget.shippingAddress['city']}, ${widget.shippingAddress['state']} ${widget.shippingAddress['zipCode']}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Text(
                    widget.shippingAddress['country'],
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppDimensions.spacing8),
                  Text(
                    widget.shippingAddress['phone'],
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppDimensions.spacing24),

            // Payment Method
            Text(
              'Payment Method',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing12),

            Container(
              padding: const EdgeInsets.all(AppDimensions.spacing16),
              decoration: BoxDecoration(
                color: AppColors.backgroundLight,
                borderRadius: BorderRadius.circular(AppDimensions.radius8),
                border: Border.all(
                  color: AppColors.secondarySilver.withOpacity(0.3),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    widget.paymentInfo['method'] == 'credit_card'
                        ? Icons.credit_card
                        : widget.paymentInfo['method'] == 'paypal'
                            ? Icons.account_balance_wallet
                            : Icons.apple,
                    color: AppColors.primaryDark,
                    size: 24,
                  ),
                  const SizedBox(width: AppDimensions.spacing12),
                  Expanded(
                    child: Text(
                      widget.paymentInfo['method'] == 'credit_card'
                          ? 'Credit/Debit Card'
                          : widget.paymentInfo['method'] == 'paypal'
                              ? 'PayPal'
                              : 'Apple Pay',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                  if (widget.paymentInfo['method'] == 'credit_card')
                    Text(
                      '•••• •••• •••• ${widget.paymentInfo['cardNumber']?.substring(widget.paymentInfo['cardNumber'].length - 4) ?? '****'}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: AppDimensions.spacing24),

            // Order Summary
            Container(
              padding: const EdgeInsets.all(AppDimensions.spacing20),
              decoration: BoxDecoration(
                color: AppColors.secondarySilver.withOpacity(0.05),
                borderRadius: BorderRadius.circular(AppDimensions.radius12),
              ),
              child: Column(
                children: [
                  _buildSummaryRow('Subtotal',
                      '\$${cartProvider.subtotal.toStringAsFixed(2)}'),
                  const SizedBox(height: AppDimensions.spacing8),
                  _buildSummaryRow(
                      'Tax', '\$${cartProvider.tax.toStringAsFixed(2)}'),
                  const SizedBox(height: AppDimensions.spacing8),
                  _buildSummaryRow(
                      'Shipping',
                      cartProvider.shipping == 0
                          ? 'Free'
                          : '\$${cartProvider.shipping.toStringAsFixed(2)}'),
                  const SizedBox(height: AppDimensions.spacing12),
                  Divider(color: AppColors.secondarySilver.withOpacity(0.3)),
                  const SizedBox(height: AppDimensions.spacing8),
                  _buildSummaryRow(
                    'Total',
                    '\$${cartProvider.total.toStringAsFixed(2)}',
                    isTotal: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppDimensions.spacing32),

            // Place Order Button
            CustomButton(
              text: _isProcessing ? 'Processing...' : 'Place Order',
              onPressed: _isProcessing ? null : _placeOrder,
              type: ButtonType.primary,
              size: ButtonSize.large,
            ),

            const SizedBox(height: AppDimensions.spacing16),

            // Terms and Conditions
            Center(
              child: Text(
                'By placing this order, you agree to our Terms of Service and Privacy Policy.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: AppDimensions.spacing20),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color:
                    isTotal ? AppColors.primaryDark : AppColors.textSecondary,
                fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
              ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: isTotal ? AppColors.primaryDark : AppColors.textPrimary,
                fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
              ),
        ),
      ],
    );
  }

  Future<void> _placeOrder() async {
    setState(() {
      _isProcessing = true;
    });

    try {
      // Simulate order processing
      await Future.delayed(const Duration(seconds: 2));

      // Clear cart and navigate to success screen
      final cartProvider = Provider.of<CartProvider>(context, listen: false);
      await cartProvider.checkout(
        shippingAddress:
            '${widget.shippingAddress['address'] ?? ''}, ${widget.shippingAddress['city'] ?? ''}, ${widget.shippingAddress['state'] ?? ''} ${widget.shippingAddress['zipCode'] ?? ''}',
        billingAddress:
            '${widget.shippingAddress['address'] ?? ''}, ${widget.shippingAddress['city'] ?? ''}, ${widget.shippingAddress['state'] ?? ''} ${widget.shippingAddress['zipCode'] ?? ''}',
        paymentMethod: widget.paymentInfo['method'] ?? '',
      );

      if (mounted) {
        Navigator.of(context).pushNamedAndRemoveUntil(
          '/order-success',
          (route) => false,
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to place order: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
      }
    }
  }
}

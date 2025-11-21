import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/cart_provider.dart';
import '../../../../utils/constants.dart';
import '../../../../widgets/custom_button.dart';
import '../../../../widgets/responsive_layout.dart';
import '../../../../core/widgets/app_header_widget.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return ResponsiveLayout(
      showBottomNav: false,
      showAppBar: false,

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).scaffoldBackgroundColor,
              Theme.of(context).scaffoldBackgroundColor.withOpacity(0.95),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            const AppHeaderWidget(),
            Expanded(
              child: SafeArea(
                bottom: false,
                child: cartProvider.items.isEmpty
                    ? _buildEmptyCart()
                    : _buildCartContent(cartProvider),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 80,
            color: AppColors.secondarySilver,
          ),
          const SizedBox(height: AppDimensions.spacing16),
          Text(
            'Your cart is empty',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          const SizedBox(height: AppDimensions.spacing8),
          Text(
            'Add some products to get started',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          const SizedBox(height: AppDimensions.spacing24),
          CustomButton(
            text: 'Continue Shopping',
            onPressed: () => Navigator.of(context).pushNamed('/products'),
            type: ButtonType.primary,
            size: ButtonSize.large,
          ),
        ],
      ),
    );
  }

  Widget _buildCartContent(CartProvider cartProvider) {
    return Column(
      children: [
        // Cart Items
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(AppDimensions.spacing16),
            itemCount: cartProvider.items.length,
            itemBuilder: (context, index) {
              final item = cartProvider.items[index];
              return Container(
                margin: const EdgeInsets.only(bottom: AppDimensions.spacing12),
                decoration: BoxDecoration(
                  color: AppColors.backgroundLight,
                  borderRadius: BorderRadius.circular(AppDimensions.radius12),
                  boxShadow: [AppShadows.small],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppDimensions.spacing16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Product Image
                      Container(
                        width: 80,
                        height: 80,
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

                      // Product Details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.product.name,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: AppDimensions.spacing4),
                            Text(
                              item.product.traderName,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                            ),
                            const SizedBox(height: AppDimensions.spacing8),
                            Text(
                              '\$${item.product.price.toStringAsFixed(2)}',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primaryDark,
                                  ),
                            ),
                          ],
                        ),
                      ),

                      // Quantity Controls
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          // Remove Button
                          IconButton(
                            onPressed: () {
                              cartProvider.removeItem(item.product.id);
                            },
                            icon: const Icon(
                              Icons.close,
                              size: 20,
                              color: AppColors.accentRed,
                            ),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          ),

                          const Spacer(),

                          // Quantity Selector
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppColors.secondarySilver,
                                width: 1,
                              ),
                              borderRadius:
                                  BorderRadius.circular(AppDimensions.radius8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  onPressed: item.quantity > 1
                                      ? () => cartProvider
                                          .decrementQuantity(item.product.id)
                                      : null,
                                  icon: const Icon(Icons.remove, size: 16),
                                  color: AppColors.primaryDark,
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(
                                    minWidth: 32,
                                    minHeight: 32,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppDimensions.spacing12,
                                    vertical: AppDimensions.spacing4,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.symmetric(
                                      vertical: BorderSide(
                                        color: AppColors.secondarySilver,
                                        width: 1,
                                      ),
                                    ),
                                  ),
                                  child: Text(
                                    item.quantity.toString(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () => cartProvider
                                      .incrementQuantity(item.product.id),
                                  icon: const Icon(Icons.add, size: 16),
                                  color: AppColors.primaryDark,
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(
                                    minWidth: 32,
                                    minHeight: 32,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: AppDimensions.spacing8),

                          // Item Total
                          Text(
                            '\$${(item.product.price * item.quantity).toStringAsFixed(2)}',
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primaryDark,
                                    ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        // Order Summary
        Container(
          padding: const EdgeInsets.all(AppDimensions.spacing20),
          decoration: BoxDecoration(
            color: AppColors.backgroundLight,
            border: Border(
              top: BorderSide(
                color: AppColors.secondarySilver.withOpacity(0.2),
                width: 1,
              ),
            ),
          ),
          child: Column(
            children: [
              // Summary Items
              _buildSummaryRow(
                  'Subtotal', '\$${cartProvider.subtotal.toStringAsFixed(2)}'),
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

              // Total
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.spacing16,
                  vertical: AppDimensions.spacing12,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryDark.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(AppDimensions.radius8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    Text(
                      '\$${cartProvider.total.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryDark,
                          ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppDimensions.spacing20),

              // Checkout Button
              CustomButton(
                text: 'Proceed to Checkout',
                onPressed: () => Navigator.of(context).pushNamed('/checkout'),
                type: ButtonType.primary,
                size: ButtonSize.large,
              ),

              const SizedBox(height: AppDimensions.spacing12),

              // Continue Shopping
              TextButton(
                onPressed: () => Navigator.of(context).pushNamed('/products'),
                child: Text(
                  'Continue Shopping',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.primaryDark,
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
              ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
              ),
        ),
      ],
    );
  }
}

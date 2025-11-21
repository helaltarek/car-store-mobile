import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../../domain/entities/product_entity.dart';
import '../../../../utils/constants.dart';
import '../../../../services/helpers.dart';
import '../../../../widgets/custom_button.dart';

class ProductCard extends StatelessWidget {
  final ProductEntity product;
  final VoidCallback? onTap;
  final VoidCallback? onAddToCart;
  final VoidCallback? onToggleFavorite;
  final bool showAddToCart;
  final bool isCompact;
  final bool isFavorited;

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
    this.onAddToCart,
    this.onToggleFavorite,
    this.showAddToCart = true,
    this.isCompact = false,
    this.isFavorited = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(AppDimensions.radius16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image with Favorite Button
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppDimensions.radius16),
                    topRight: Radius.circular(AppDimensions.radius16),
                  ),
                  child: AspectRatio(
                    aspectRatio: 4 / 3,
                    child: CachedNetworkImage(
                      imageUrl: Helpers.getImageUrl(product.imageUrl),
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: AppColors.secondarySilver.withOpacity(0.2),
                        child: const Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                                AppColors.primaryDark),
                          ),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: AppColors.secondarySilver.withOpacity(0.2),
                        child: const Icon(
                          Icons.image_not_supported,
                          color: AppColors.textSecondary,
                          size: 40,
                        ),
                      ),
                    ),
                  ),
                ),
                // Favorite Button
                Positioned(
                  top: AppDimensions.spacing12,
                  right: AppDimensions.spacing12,
                  child: GestureDetector(
                    onTap: onToggleFavorite,
                    child: Container(
                      padding: const EdgeInsets.all(AppDimensions.spacing8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        isFavorited ? Icons.favorite : Icons.favorite_border,
                        color: isFavorited
                            ? AppColors.error
                            : AppColors.textSecondary,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Product Info
            Padding(
              padding: const EdgeInsets.all(AppDimensions.spacing12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Trader Name
                  if (product.traderName.isNotEmpty)
                    Text(
                      product.traderName,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                  // Product Name
                  Text(
                    product.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      height: 1.2,
                    ),
                    maxLines: isCompact ? 1 : 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: AppDimensions.spacing4),

                  // Category
                  Text(
                    product.categoryName,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),

                  // Compatible Cars
                  if (product.compatibleCars != null &&
                      product.compatibleCars!.isNotEmpty) ...[
                    const SizedBox(height: AppDimensions.spacing4),
                    Text(
                      'يناسب: ${product.compatibleCars!.take(2).join(', ')}${product.compatibleCars!.length > 2 ? '...' : ''}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.primaryDark,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],

                  const SizedBox(height: AppDimensions.spacing8),

                  // Price
                  Row(
                    children: [
                      // Show discount price if available
                      if (product.isOnSale && product.discountPrice != null)
                        Text(
                          Helpers.formatCurrency(product.discountPrice!),
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: AppColors.accentRed,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      Text(
                        Helpers.formatCurrency(product.price),
                        style: theme.textTheme.titleLarge?.copyWith(
                          color:
                              product.isOnSale && product.discountPrice != null
                                  ? AppColors.textSecondary
                                  : AppColors.primaryDark,
                          fontWeight: FontWeight.w700,
                          decoration:
                              product.isOnSale && product.discountPrice != null
                                  ? TextDecoration.lineThrough
                                  : null,
                        ),
                      ),
                      if (product.isOnSale &&
                          product.discountPercentage != null)
                        Container(
                          margin: const EdgeInsets.only(
                              left: AppDimensions.spacing8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimensions.spacing16,
                            vertical: AppDimensions.spacing12,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.accentRed,
                            borderRadius:
                                BorderRadius.circular(AppDimensions.radius4),
                          ),
                          child: Text(
                            '-${product.discountPercentage!.toStringAsFixed(0)}%',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: AppColors.textLight,
                              fontWeight: FontWeight.w600,
                              fontSize: 10,
                            ),
                          ),
                        ),
                    ],
                  ),

                  // Rating
                  if (product.rating > 0) ...[
                    const SizedBox(height: AppDimensions.spacing4),
                    Row(
                      children: [
                        RatingBar.builder(
                          initialRating: product.rating,
                          minRating: 1,
                          direction: Axis.horizontal,
                          allowHalfRating: true,
                          itemCount: 5,
                          itemSize: 12,
                          ignoreGestures: true,
                          itemBuilder: (context, _) => const Icon(
                            Icons.star,
                            color: AppColors.accentYellow,
                          ),
                          onRatingUpdate: (rating) {},
                        ),
                        const SizedBox(width: AppDimensions.spacing4),
                        Text(
                          '${product.rating}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],

                  // Stock Status
                  if (product.stockQuantity <= 0)
                    Container(
                      margin:
                          const EdgeInsets.only(top: AppDimensions.spacing4),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.spacing8,
                        vertical: AppDimensions.spacing4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.error.withOpacity(0.1),
                        borderRadius:
                            BorderRadius.circular(AppDimensions.radius4),
                      ),
                      child: Text(
                        'Out of Stock',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.error,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                  // Add to Cart Button
                  if (showAddToCart && product.stockQuantity > 0)
                    Container(
                      margin:
                          const EdgeInsets.only(top: AppDimensions.spacing12),
                      child: CustomButton(
                        text: 'Add to Cart',
                        onPressed: onAddToCart,
                        size: ButtonSize.small,
                        type: ButtonType.primary,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

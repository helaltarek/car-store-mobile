import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../../data/models/product.dart';
import '../../../cart/presentation/provider/cart_provider.dart';
import '../../../../utils/constants.dart';
import '../../../../widgets/custom_button.dart';
import '../../../../widgets/review_card.dart';
import '../../domain/entities/product_entity.dart';
import '../widget/product_card.dart';
import '../provider/product_provider.dart';

class ProductDetailScreen extends StatefulWidget {
  final ProductEntity product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _selectedImageIndex = 0;
  int _quantity = 1;
  bool _isFavorite = false;
  List<ProductEntity> _relatedProducts = [];
  bool _isLoadingRelated = false;

  @override
  void initState() {
    super.initState();
    _loadRelatedProducts();
  }

  Future<void> _loadRelatedProducts() async {
    setState(() {
      _isLoadingRelated = true;
    });

    final productProvider =
        Provider.of<ProductProvider>(context, listen: false);
    final relatedProducts =
        await productProvider.getRelatedProducts(widget.product.id, limit: 4);

    if (mounted) {
      setState(() {
        _relatedProducts = relatedProducts;
        _isLoadingRelated = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Images
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            leading: IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: Container(
                padding: const EdgeInsets.all(AppDimensions.spacing8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface.withOpacity(0.9),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.arrow_back,
                  color: Theme.of(context).colorScheme.onSurface,
                  size: 20,
                ),
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  setState(() {
                    _isFavorite = !_isFavorite;
                  });
                  // TODO: Add to favorites
                },
                icon: Container(
                  padding: const EdgeInsets.all(AppDimensions.spacing8),
                  decoration: BoxDecoration(
                    color:
                        Theme.of(context).colorScheme.surface.withOpacity(0.9),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: _isFavorite
                        ? AppColors.accentRed
                        : Theme.of(context).colorScheme.onSurface,
                    size: 20,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  // TODO: Share product
                },
                icon: Container(
                  padding: const EdgeInsets.all(AppDimensions.spacing8),
                  decoration: BoxDecoration(
                    color:
                        Theme.of(context).colorScheme.surface.withOpacity(0.9),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.share,
                    color: Theme.of(context).colorScheme.onSurface,
                    size: 20,
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: _buildImageCarousel(),
            ),
          ),

          // Product Details
          SliverToBoxAdapter(
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppDimensions.radius20),
                  topRight: Radius.circular(AppDimensions.radius20),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Info
                  Padding(
                    padding: const EdgeInsets.all(AppDimensions.spacing20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title and Price
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                widget.product.name,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall
                                    ?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primaryDark,
                                    ),
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                // Show discount price if available
                                if (widget.product.isOnSale &&
                                    widget.product.discountPrice != null)
                                  Text(
                                    '\$${widget.product.discountPrice!.toStringAsFixed(2)}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.accentRed,
                                        ),
                                  ),
                                Text(
                                  '\$${widget.product.price.toStringAsFixed(2)}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall
                                      ?.copyWith(
                                        fontWeight: FontWeight.w700,
                                        color: widget.product.isOnSale &&
                                                widget.product.discountPrice !=
                                                    null
                                            ? AppColors.textSecondary
                                            : AppColors.primaryDark,
                                        decoration: widget.product.isOnSale &&
                                                widget.product.discountPrice !=
                                                    null
                                            ? TextDecoration.lineThrough
                                            : null,
                                      ),
                                ),
                                if (widget.product.isOnSale &&
                                    widget.product.discountPercentage != null)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppDimensions.spacing8,
                                      vertical: AppDimensions.spacing4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.accentRed,
                                      borderRadius: BorderRadius.circular(
                                          AppDimensions.radius8),
                                    ),
                                    child: Text(
                                      '-${widget.product.discountPercentage!.toStringAsFixed(0)}%',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: AppColors.textLight,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: AppDimensions.spacing12),

                        // Rating and Stock
                        Row(
                          children: [
                            RatingBar.builder(
                              initialRating: widget.product.rating,
                              minRating: 1,
                              direction: Axis.horizontal,
                              allowHalfRating: true,
                              itemCount: 5,
                              itemSize: 16,
                              ignoreGestures: true,
                              itemBuilder: (context, _) => const Icon(
                                Icons.star,
                                color: AppColors.accentYellow,
                              ),
                              onRatingUpdate: (rating) {},
                            ),
                            const SizedBox(width: AppDimensions.spacing8),
                            Text(
                              '${widget.product.rating} (${widget.product.reviewCount} reviews)',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppDimensions.spacing8,
                                vertical: AppDimensions.spacing4,
                              ),
                              decoration: BoxDecoration(
                                color: widget.product.stockQuantity > 0
                                    ? AppColors.success.withOpacity(0.1)
                                    : AppColors.accentRed.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(
                                    AppDimensions.radius8),
                              ),
                              child: Text(
                                widget.product.stockQuantity > 0
                                    ? 'In Stock'
                                    : 'Out of Stock',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: widget.product.stockQuantity > 0
                                          ? AppColors.success
                                          : AppColors.accentRed,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: AppDimensions.spacing16),

                        // Description
                        Text(
                          'Description',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                        const SizedBox(height: AppDimensions.spacing8),
                        Text(
                          widget.product.description ??
                              'No description available',
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: AppColors.textSecondary,
                                    height: 1.6,
                                  ),
                        ),

                        const SizedBox(height: AppDimensions.spacing20),

                        // Compatible Cars
                        if (widget.product.compatibleCars != null &&
                            widget.product.compatibleCars!.isNotEmpty) ...[
                          Text(
                            'السيارات المتوافقة',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          const SizedBox(height: AppDimensions.spacing12),
                          Wrap(
                            spacing: AppDimensions.spacing8,
                            runSpacing: AppDimensions.spacing8,
                            children: widget.product.compatibleCars!
                                .map(
                                  (car) => Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppDimensions.spacing12,
                                      vertical: AppDimensions.spacing8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.primaryDark
                                          .withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(
                                          AppDimensions.radius8),
                                      border: Border.all(
                                        color: AppColors.primaryDark
                                            .withOpacity(0.2),
                                        width: 1,
                                      ),
                                    ),
                                    child: Text(
                                      car,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            color: AppColors.primaryDark,
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                          const SizedBox(height: AppDimensions.spacing20),
                        ],

                        // Specifications
                        if (widget.product.specifications != null &&
                            widget.product.specifications!.isNotEmpty) ...[
                          Text(
                            'Specifications',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          const SizedBox(height: AppDimensions.spacing12),
                          ...widget.product.specifications!.entries.map(
                            (spec) => Padding(
                              padding: const EdgeInsets.only(
                                  bottom: AppDimensions.spacing8),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 120,
                                    child: Text(
                                      '${spec.key}:',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.textSecondary,
                                          ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      spec.value.toString(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            color: AppColors.primaryDark,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  // Quantity Selector
                  Container(
                    padding: const EdgeInsets.all(AppDimensions.spacing20),
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .surface
                          .withOpacity(0.05),
                      border: Border(
                        top: BorderSide(
                          color: Theme.of(context).dividerColor,
                          width: 1,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(
                          'Quantity',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                        const Spacer(),
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Theme.of(context).colorScheme.outline,
                              width: 1,
                            ),
                            borderRadius:
                                BorderRadius.circular(AppDimensions.radius8),
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: _quantity > 1
                                    ? () => setState(() => _quantity--)
                                    : null,
                                icon: const Icon(Icons.remove, size: 16),
                                color: AppColors.primaryDark,
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppDimensions.spacing16,
                                  vertical: AppDimensions.spacing8,
                                ),
                                decoration: BoxDecoration(
                                  border: Border.symmetric(
                                    vertical: BorderSide(
                                      color:
                                          Theme.of(context).colorScheme.outline,
                                      width: 1,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  _quantity.toString(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ),
                              IconButton(
                                onPressed: () => setState(() => _quantity++),
                                icon: const Icon(Icons.add, size: 16),
                                color: AppColors.primaryDark,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Reviews Section
                  if (widget.product.reviewCount > 0) ...[
                    Padding(
                      padding: const EdgeInsets.all(AppDimensions.spacing20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Customer Reviews',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              TextButton(
                                onPressed: () {
                                  // TODO: Navigate to all reviews
                                },
                                child: Text(
                                  'View All',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: AppColors.primaryDark,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppDimensions.spacing12),
                          // Placeholder for reviews - will be implemented with actual review data
                          Container(
                            padding:
                                const EdgeInsets.all(AppDimensions.spacing16),
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .surface
                                  .withOpacity(0.05),
                              borderRadius:
                                  BorderRadius.circular(AppDimensions.radius12),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  color: AppColors.accentYellow,
                                  size: 20,
                                ),
                                const SizedBox(width: AppDimensions.spacing8),
                                Text(
                                  '${widget.product.rating} out of 5 stars',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                                const Spacer(),
                                Text(
                                  '${widget.product.reviewCount} reviews',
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
                        ],
                      ),
                    ),
                  ],

                  // Related Products Section
                  if (_relatedProducts.isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.all(AppDimensions.spacing20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Related Products',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          const SizedBox(height: AppDimensions.spacing12),
                          SizedBox(
                            height: 330,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: _relatedProducts.length,
                              itemBuilder: (context, index) {
                                final relatedProduct = _relatedProducts[index];
                                return Container(
                                  width: 200,
                                  height: 320,
                                  margin: EdgeInsets.only(
                                    right: index < _relatedProducts.length - 1
                                        ? AppDimensions.spacing12
                                        : 0,
                                  ),
                                  child: ProductCard(
                                    product: relatedProduct,
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              ProductDetailScreen(
                                            product: relatedProduct,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  // Bottom Actions
                  Container(
                    padding: const EdgeInsets.all(AppDimensions.spacing20),
                    decoration: BoxDecoration(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      border: Border(
                        top: BorderSide(
                          color: Theme.of(context).dividerColor,
                          width: 1,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            text: 'Add to Cart',
                            onPressed: widget.product.stockQuantity > 0
                                ? () {
                                    // cartProvider.addItem(widget.product,
                                    //     quantity: _quantity);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          '${widget.product.name} added to cart',
                                        ),
                                        backgroundColor: AppColors.success,
                                        action: SnackBarAction(
                                          label: 'View Cart',
                                          textColor: AppColors.textLight,
                                          onPressed: () {
                                            Navigator.of(context)
                                                .pushNamed('/cart');
                                          },
                                        ),
                                      ),
                                    );
                                  }
                                : null,
                            type: ButtonType.primary,
                            size: ButtonSize.large,
                          ),
                        ),
                        const SizedBox(width: AppDimensions.spacing12),
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Theme.of(context).colorScheme.outline,
                              width: 1,
                            ),
                            borderRadius:
                                BorderRadius.circular(AppDimensions.radius12),
                          ),
                          child: IconButton(
                            onPressed: () {
                              // TODO: Implement buy now
                            },
                            icon: const Icon(
                              Icons.flash_on,
                              color: AppColors.primaryDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageCarousel() {
    final images = widget.product.images ?? [widget.product.imageUrl ?? ''];

    return Stack(
      children: [
        // Main Image
        PageView.builder(
          itemCount: images.length,
          onPageChanged: (index) {
            setState(() {
              _selectedImageIndex = index;
            });
          },
          itemBuilder: (context, index) {
            final imageUrl = images[index];
            if (imageUrl.isEmpty) {
              return Container(
                color: Theme.of(context).colorScheme.surface.withOpacity(0.3),
                child: Icon(
                  Icons.image_not_supported,
                  color:
                      Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                  size: 40,
                ),
              );
            }
            return CachedNetworkImage(
              imageUrl: imageUrl,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                color: Theme.of(context).colorScheme.surface.withOpacity(0.3),
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
              errorWidget: (context, url, error) => Container(
                color: Theme.of(context).colorScheme.surface.withOpacity(0.3),
                child: Icon(
                  Icons.error_outline,
                  color: Theme.of(context).colorScheme.error,
                  size: 40,
                ),
              ),
            );
          },
        ),

        // Image Indicators
        if (images.length > 1)
          Positioned(
            bottom: AppDimensions.spacing16,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                images.length,
                (index) => Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _selectedImageIndex == index
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context)
                            .colorScheme
                            .primary
                            .withOpacity(0.5),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

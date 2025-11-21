import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../models/service.dart';
import '../utils/constants.dart';
import '../services/helpers.dart';
import 'custom_button.dart';

class ServiceCard extends StatelessWidget {
  final Service service;
  final VoidCallback? onTap;
  final VoidCallback? onBookNow;
  final bool showBookNow;
  final bool isCompact;

  const ServiceCard({
    super.key,
    required this.service,
    this.onTap,
    this.onBookNow,
    this.showBookNow = true,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(AppDimensions.radius12),
          boxShadow: [AppShadows.small],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Service Image
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppDimensions.radius12),
                topRight: Radius.circular(AppDimensions.radius12),
              ),
              child: AspectRatio(
                aspectRatio: 4 / 3,
                child: CachedNetworkImage(
                  imageUrl: Helpers.getImageUrl(service.imageUrl),
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: AppColors.secondarySilver.withOpacity(0.3),
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: AppColors.secondarySilver.withOpacity(0.3),
                    child: const Icon(
                      Icons.build,
                      color: AppColors.textSecondary,
                      size: 48,
                    ),
                  ),
                ),
              ),
            ),

            // Service Info
            Padding(
              padding: const EdgeInsets.all(AppDimensions.spacing12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Trader Name
                  Text(
                    service.traderName,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  // Service Name
                  Text(
                    service.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      height: 1.2,
                    ),
                    maxLines: isCompact ? 1 : 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: AppDimensions.spacing4),

                  // Rating and Reviews
                  Row(
                    children: [
                      RatingBarIndicator(
                        rating: service.rating,
                        itemBuilder: (context, index) => const Icon(
                          Icons.star,
                          color: AppColors.accentYellow,
                        ),
                        itemCount: 5,
                        itemSize: 14,
                        unratedColor: AppColors.secondarySilver,
                      ),
                      const SizedBox(width: AppDimensions.spacing4),
                      Text(
                        '${service.rating.toStringAsFixed(1)} (${service.reviewCount})',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppDimensions.spacing8),

                  // Duration
                  Row(
                    children: [
                      const Icon(
                        Icons.access_time,
                        size: 16,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: AppDimensions.spacing4),
                      Text(
                        Helpers.formatDuration(service.estimatedDuration),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppDimensions.spacing8),

                  // Price
                  Text(
                    Helpers.formatCurrency(service.price),
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  // Availability Status
                  if (!service.isAvailable)
                    Container(
                      margin:
                          const EdgeInsets.only(top: AppDimensions.spacing4),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.spacing8,
                        vertical: AppDimensions.spacing4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.warning.withOpacity(0.1),
                        borderRadius:
                            BorderRadius.circular(AppDimensions.radius4),
                      ),
                      child: Text(
                        'Currently Unavailable',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.warning,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                  // Features (if not compact)
                  if (!isCompact && service.features.isNotEmpty)
                    Container(
                      margin:
                          const EdgeInsets.only(top: AppDimensions.spacing12),
                      child: Wrap(
                        spacing: AppDimensions.spacing4,
                        runSpacing: AppDimensions.spacing4,
                        children: service.features.take(3).map((feature) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppDimensions.spacing8,
                              vertical: AppDimensions.spacing4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.secondarySilver.withOpacity(0.3),
                              borderRadius:
                                  BorderRadius.circular(AppDimensions.radius8),
                            ),
                            child: Text(
                              feature,
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                  // Book Now Button
                  if (showBookNow && service.isAvailable)
                    Container(
                      margin:
                          const EdgeInsets.only(top: AppDimensions.spacing12),
                      child: CustomButton(
                        text: 'Book Now',
                        onPressed: onBookNow,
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

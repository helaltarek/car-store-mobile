import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../models/review.dart';
import '../utils/constants.dart';
import '../services/helpers.dart';

class ReviewCard extends StatelessWidget {
  final Review review;
  final bool showProductName;
  final bool isCompact;

  const ReviewCard({
    super.key,
    required this.review,
    this.showProductName = false,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacing16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        boxShadow: [AppShadows.small],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with User Info and Rating
          Row(
            children: [
              // User Avatar
              CircleAvatar(
                radius: isCompact ? 16 : 20,
                backgroundColor: AppColors.primaryDark.withOpacity(0.1),
                child: Text(
                  review.userName.isNotEmpty
                      ? review.userName[0].toUpperCase()
                      : '?',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: AppColors.primaryDark,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(width: AppDimensions.spacing12),

              // User Name and Date
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.userName,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      Helpers.formatDate(review.createdAt),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              // Rating
              RatingBarIndicator(
                rating: review.rating,
                itemBuilder: (context, index) => const Icon(
                  Icons.star,
                  color: AppColors.accentYellow,
                ),
                itemCount: 5,
                itemSize: isCompact ? 14 : 16,
                unratedColor: AppColors.secondarySilver,
              ),
            ],
          ),

          // Product Name (if shown)
          if (showProductName && review.productName != null) ...[
            const SizedBox(height: AppDimensions.spacing8),
            Text(
              review.productName!,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],

          // Review Text
          if (review.comment.isNotEmpty) ...[
            const SizedBox(height: AppDimensions.spacing12),
            Text(
              review.comment,
              style: theme.textTheme.bodyMedium?.copyWith(
                height: 1.5,
              ),
            ),
          ],

          // Review Images (if any)
          if (review.images.isNotEmpty) ...[
            const SizedBox(height: AppDimensions.spacing12),
            SizedBox(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: review.images.length,
                itemBuilder: (context, index) {
                  return Container(
                    width: 60,
                    height: 60,
                    margin:
                        const EdgeInsets.only(right: AppDimensions.spacing8),
                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radius8),
                      image: DecorationImage(
                        image: review.images[index].isNotEmpty
                            ? NetworkImage(review.images[index])
                            : const AssetImage(
                                    'assets/images/logo_no_background.png')
                                as ImageProvider,
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],

          // Helpful/Vote Actions
          if (!isCompact) ...[
            const SizedBox(height: AppDimensions.spacing12),
            Row(
              children: [
                // Helpful Button
                TextButton.icon(
                  onPressed: () {
                    // TODO: Implement helpful vote
                  },
                  icon: Icon(
                    review.isHelpful ? Icons.thumb_up : Icons.thumb_up_outlined,
                    size: 16,
                    color: review.isHelpful
                        ? AppColors.primaryDark
                        : AppColors.textSecondary,
                  ),
                  label: Text(
                    'Helpful (${review.helpfulCount})',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: review.isHelpful
                          ? AppColors.primaryDark
                          : AppColors.textSecondary,
                    ),
                  ),
                  style: TextButton.styleFrom(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  ),
                ),

                // Report Button
                TextButton(
                  onPressed: () {
                    // TODO: Implement report functionality
                  },
                  child: Text(
                    'Report',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  style: TextButton.styleFrom(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

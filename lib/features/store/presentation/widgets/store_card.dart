import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../utils/constants.dart';
import '../../domain/entities/store_entity.dart';

class StoreCard extends StatelessWidget {
  final StoreEntity store;
  final VoidCallback? onTap;

  const StoreCard({
    super.key,
    required this.store,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius16),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radius16),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.spacing16),
          child: Column(
            children: [
              // Store Logo
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppDimensions.radius12),
                  color: AppColors.secondarySilver.withOpacity(0.1),
                ),
                child: store.logoUrl != null
                    ? ClipRRect(
                        borderRadius:
                            BorderRadius.circular(AppDimensions.radius12),
                        child: CachedNetworkImage(
                          imageUrl: store.logoUrl!,
                          width: 80,
                          height: 80,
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
                          errorWidget: (context, url, error) => const Icon(
                            Icons.store,
                            color: AppColors.secondarySilver,
                            size: 40,
                          ),
                        ),
                      )
                    : const Icon(
                        Icons.store,
                        color: AppColors.secondarySilver,
                        size: 40,
                      ),
              ),

              const SizedBox(height: AppDimensions.spacing16),

              // Store Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Store Name
                    Text(
                      store.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            height: 1.2,
                          ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: AppDimensions.spacing8),

                    // Store Description
                    if (store.description != null &&
                        store.description!.isNotEmpty)
                      Text(
                        store.description!,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),

                    const SizedBox(height: AppDimensions.spacing8),

                    // Store Details Row
                    if (store.phone != null ||
                        (store.openingTime != null &&
                            store.closingTime != null))
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (store.phone != null) ...[
                            const Icon(
                              Icons.phone,
                              size: 16,
                              color: AppColors.secondarySilver,
                            ),
                            const SizedBox(width: AppDimensions.spacing4),
                            Expanded(
                              child: Text(
                                store.phone!,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: AppColors.textSecondary,
                                    ),
                              ),
                            ),
                          ],
                          if (store.phone != null &&
                              (store.openingTime != null &&
                                  store.closingTime != null)) ...[
                            const SizedBox(width: AppDimensions.spacing8),
                            Container(
                              width: 1,
                              height: 12,
                              color: AppColors.secondarySilver.withOpacity(0.3),
                            ),
                            const SizedBox(width: AppDimensions.spacing8),
                          ],
                          if (store.openingTime != null &&
                              store.closingTime != null) ...[
                            const Icon(
                              Icons.access_time,
                              size: 16,
                              color: AppColors.secondarySilver,
                            ),
                            const SizedBox(width: AppDimensions.spacing4),
                            Expanded(
                              child: Text(
                                '${store.openingTime} - ${store.closingTime}',
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: AppColors.textSecondary,
                                    ),
                              ),
                            ),
                          ],
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

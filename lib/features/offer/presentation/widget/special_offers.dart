import 'package:flutter/material.dart';

import '../../../../utils/constants.dart';
import '../../../home/presentation/provider/home_controller.dart';

class SpecialOffers extends StatelessWidget {
  const SpecialOffers({super.key, required this.homeController});
  final HomeController homeController;

  @override
  Widget build(BuildContext context) {
    if (homeController.offers.isEmpty) {
      return const SizedBox.shrink();
    }

    final offer = homeController.offers.first; // Use first offer for now
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spacing16,
      ),
      padding: const EdgeInsets.all(AppDimensions.spacing20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.accentRed, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppDimensions.radius16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  offer['title'] ?? '',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: AppColors.textLight,
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: AppDimensions.spacing4),
                Text(
                  offer['description'] ?? '',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textLight.withOpacity(0.9),
                      ),
                ),
                const SizedBox(height: AppDimensions.spacing12),
                ElevatedButton(
                  onPressed: () => Navigator.of(context)
                      .pushNamed(offer['route'] ?? 'productListing'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accentYellow,
                    foregroundColor: AppColors.primaryDark,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.spacing20,
                      vertical: AppDimensions.spacing8,
                    ),
                  ),
                  child: Text(offer['button_text'] ?? 'Shop Now'),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.local_offer,
            color: AppColors.accentYellow,
            size: 60,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../utils/constants.dart';

class FilterBar extends StatelessWidget {
  final List<String> categories;
  final String? selectedCategory;
  final Function(String?)? onCategorySelected;
  final RangeValues? priceRange;
  final Function(RangeValues)? onPriceRangeChanged;
  final List<String> sortOptions;
  final String? selectedSort;
  final Function(String?)? onSortSelected;
  final VoidCallback? onClearFilters;

  const FilterBar({
    super.key,
    required this.categories,
    this.selectedCategory,
    this.onCategorySelected,
    this.priceRange,
    this.onPriceRangeChanged,
    required this.sortOptions,
    this.selectedSort,
    this.onSortSelected,
    this.onClearFilters,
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
          // Header with Clear Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Filters',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (onClearFilters != null)
                TextButton(
                  onPressed: onClearFilters,
                  child: Text(
                    'Clear All',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: AppDimensions.spacing16),

          // Categories
          Text(
            'Category',
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppDimensions.spacing8),
          Wrap(
            spacing: AppDimensions.spacing8,
            runSpacing: AppDimensions.spacing8,
            children: [
              _buildCategoryChip(context, 'All', null),
              ...categories.map((category) =>
                  _buildCategoryChip(context, category, category)),
            ],
          ),

          const SizedBox(height: AppDimensions.spacing20),

          // Price Range
          if (priceRange != null && onPriceRangeChanged != null) ...[
            Text(
              'Price Range',
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppDimensions.spacing8),
            RangeSlider(
              values: priceRange!,
              min: 0,
              max: 10000,
              divisions: 100,
              labels: RangeLabels(
                '\$${priceRange!.start.round()}',
                '\$${priceRange!.end.round()}',
              ),
              onChanged: onPriceRangeChanged,
              activeColor: AppColors.primaryDark,
              inactiveColor: AppColors.secondarySilver,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '\$0',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                Text(
                  '\$10,000+',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],

          const SizedBox(height: AppDimensions.spacing20),

          // Sort Options
          Text(
            'Sort By',
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppDimensions.spacing8),
          DropdownButtonFormField<String>(
            value: selectedSort,
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.spacing12,
                vertical: AppDimensions.spacing8,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radius8),
                borderSide: BorderSide(
                  color: AppColors.secondarySilver,
                  width: 1,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radius8),
                borderSide: BorderSide(
                  color: AppColors.secondarySilver,
                  width: 1,
                ),
              ),
            ),
            items: sortOptions.map((option) {
              return DropdownMenuItem(
                value: option,
                child: Text(option),
              );
            }).toList(),
            onChanged: onSortSelected,
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(BuildContext context, String label, String? value) {
    final isSelected = selectedCategory == value;
    final theme = Theme.of(context);

    return FilterChip(
      label: Text(
        label,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: isSelected ? AppColors.textLight : AppColors.textPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
      selected: isSelected,
      onSelected: (selected) {
        onCategorySelected?.call(selected ? value : null);
      },
      backgroundColor: AppColors.secondarySilver.withOpacity(0.3),
      selectedColor: AppColors.primaryDark,
      checkmarkColor: AppColors.textLight,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius16),
      ),
    );
  }
}

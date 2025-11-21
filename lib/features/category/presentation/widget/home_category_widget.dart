import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/widgets/custom_image_widget.dart';
import '../provider/category_provider.dart';
import '../../../../utils/constants.dart';
import '../../../product/presentation/screens/product_listing_screen.dart';

class HomeCategoryWidget extends StatelessWidget {
  const HomeCategoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: AppDimensions.spacing20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: AppDimensions.spacing16),
            child: Text(
              'Shop by Category',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
          ),
          const SizedBox(height: AppDimensions.spacing12),
          Consumer<CategoryProvider>(
            builder: (context, categoryProvider, child) => SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.spacing16),
                itemCount: categoryProvider.categories.length,
                itemBuilder: (context, index) {
                  final category = categoryProvider.categories[index];
                  return Container(
                    // width: 100,
                    // height: 150,
                    decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(12)),
                    margin:
                        const EdgeInsets.only(right: AppDimensions.spacing16),
                    child: Column(
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) =>
                                  const ProductListingScreen(),
                            ));
                          },
                          borderRadius:
                              BorderRadius.circular(AppDimensions.radius12),
                          child: Container(
                              width: 85,
                              height: 85,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(
                                    AppDimensions.radius12),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  category.image.isNotEmpty
                                      ? CustomImageWidget(
                                          imageUrl: category.image,
                                          height: 40,
                                          width: 40,
                                          fit: BoxFit.cover,
                                          errorWidget: Icon(
                                            Icons.category,
                                            color: Theme.of(context)
                                                .iconTheme
                                                .color,
                                            size: 28,
                                          ),
                                        )
                                      : Icon(
                                          Icons.category,
                                          color:
                                              Theme.of(context).iconTheme.color,
                                          size: 28,
                                        ),
                                  const SizedBox(
                                      height: AppDimensions.spacing4),
                                  Text(
                                    category.nameAr,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              )),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

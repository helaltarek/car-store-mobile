import 'dart:async';
import 'package:carousel_slider/carousel_slider.dart'
    as carousel_slider_controller;
import 'package:flutter/material.dart';

import '../../../../utils/constants.dart';
import '../provider/banner_provider.dart';
import '../../domain/entities/banner_entity.dart';

class BannerWidget extends StatefulWidget {
  const BannerWidget({super.key, required this.bannerProvider});

  final BannerProvider bannerProvider;

  @override
  State<BannerWidget> createState() => _BannerWidgetState();
}

class _BannerWidgetState extends State<BannerWidget> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    // Auto-slide every 3 seconds
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (widget.bannerProvider.banners.isNotEmpty && mounted) {
        final currentIndex = widget.bannerProvider.currentBannerIndex;
        final nextIndex = (currentIndex + 1) % widget.bannerProvider.banners.length;
        setState(() {
          widget.bannerProvider.updateBannerIndex(nextIndex);
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _navigateToLinkedContent(BuildContext context, BannerEntity banner) {
    if (banner.linkedId == null || banner.linkedType == null) return;

    switch (banner.linkedType) {
      case 'product':
        Navigator.of(context).pushNamed(
          '/product-detail',
          arguments: banner.linkedId,
        );
        break;
      case 'store':
        // Navigate to store detail or store listing
        Navigator.of(context).pushNamed('/store-listing');
        break;
      case 'company':
        // Navigate to company detail or company listing
        Navigator.of(context).pushNamed('/company-listing');
        break;
      case 'category':
        // Navigate to products with specific category
        Navigator.of(context).pushNamed(
          '/product-listing',
          arguments: {'category': banner.linkedId},
        );
        break;
      default:
        // Default navigation
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.bannerProvider.isLoading && widget.bannerProvider.banners.isEmpty) {
      return Container(
        height: 220,
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (widget.bannerProvider.banners.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        carousel_slider_controller.CarouselSlider(
          options: carousel_slider_controller.CarouselOptions(
            height: 200,
            autoPlay: false, // Disabled since we use custom timer
            enlargeCenterPage: false,
            viewportFraction: 0.95,
            enableInfiniteScroll: true,
            scrollPhysics: const BouncingScrollPhysics(),
            onPageChanged: (index, reason) {
              widget.bannerProvider.updateBannerIndex(index);
            },
          ),
          items: widget.bannerProvider.banners.map((banner) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: GestureDetector(
                    onTap: () {
                      if (banner.linkedId != null && banner.linkedType != null) {
                        _navigateToLinkedContent(context, banner);
                      }
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Stack(
                        children: [
                          // Background Image
                          Positioned.fill(
                            child: banner.imageUrl.isNotEmpty
                                ? Image.network(
                                    banner.imageUrl,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        color: Theme.of(context).primaryColor.withOpacity(0.1),
                                        child: const Icon(
                                          Icons.image_not_supported,
                                          size: 50,
                                          color: Colors.grey,
                                        ),
                                      );
                                    },
                                  )
                                : Container(
                                    color: Theme.of(context).primaryColor.withOpacity(0.1),
                                    child: const Icon(
                                      Icons.image,
                                      size: 50,
                                      color: Colors.grey,
                                    ),
                                  ),
                          ),

                          // Gradient Overlay
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.black.withOpacity(0.6),
                                    Colors.black.withOpacity(0.8),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          // Content
                          Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  banner.title,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black,
                                        offset: Offset(1, 1),
                                        blurRadius: 4,
                                      ),
                                    ],
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  banner.description,
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.95),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black,
                                        offset: Offset(0.5, 0.5),
                                        blurRadius: 2,
                                      ),
                                    ],
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                if (banner.linkedId != null && banner.linkedType != null) ...[
                                  const SizedBox(height: 16),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: Colors.white.withOpacity(0.3),
                                        width: 1,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          'اكتشف المزيد',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const SizedBox(width: 4),
                                        Icon(
                                          Icons.arrow_forward_ios,
                                          color: Colors.white,
                                          size: 12,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }).toList(),
        ),

        // Enhanced Banner Indicators with Animation
        Container(
          margin: const EdgeInsets.only(top: 16, bottom: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: widget.bannerProvider.banners.asMap().entries.map((entry) {
              final isSelected = widget.bannerProvider.currentBannerIndex == entry.key;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: isSelected ? 24.0 : 8.0,
                height: 8.0,
                margin: const EdgeInsets.symmetric(horizontal: 4.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4.0),
                  color: isSelected
                      ? Theme.of(context).primaryColor
                      : Colors.grey.withOpacity(0.4),
                  boxShadow: isSelected ? [
                    BoxShadow(
                      color: Theme.of(context).primaryColor.withOpacity(0.4),
                      blurRadius: 4,
                      spreadRadius: 1,
                    ),
                  ] : null,
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

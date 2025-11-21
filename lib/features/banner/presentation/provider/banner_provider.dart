import 'package:flutter/material.dart';
import 'package:dartz/dartz.dart';
import '../../domain/usecases/get_banners_usecase.dart';
import '../../domain/entities/banner_entity.dart';

class BannerProvider extends ChangeNotifier {
  final GetBannersUseCase getBannersUseCase;

  BannerProvider({required this.getBannersUseCase});

  bool _isLoading = false;
  int _currentBannerIndex = 0;
  List<BannerEntity> _banners = [];

  bool get isLoading => _isLoading;
  int get currentBannerIndex => _currentBannerIndex;
  List<BannerEntity> get banners => _banners;

  Future<void> loadBanners() async {
    _isLoading = true;
    notifyListeners();

    final result = await getBannersUseCase();

    result.fold(
      (failure) {
        debugPrint('Error loading banners: $failure');
        _banners = [];
      },
      (banners) {
        _banners = banners;
      },
    );

    _isLoading = false;
    notifyListeners();
  }

  void updateBannerIndex(int index) {
    _currentBannerIndex = index;
    notifyListeners();
  }

  void refreshData() {
    loadBanners();
  }
}

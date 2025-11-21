import 'package:flutter/material.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/usecases/get_categories_usecase.dart';

class CategoryProvider extends ChangeNotifier {
  final GetCategoriesUseCase getCategoriesUseCase;

  CategoryProvider({required this.getCategoriesUseCase});

  List<CategoryEntity> _categories = [];
  bool _isLoading = false;
  String? _error;

  List<CategoryEntity> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadCategories() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await getCategoriesUseCase();

    result.fold(
      (failure) {
        _error = _mapFailureToMessage(failure);
        _categories = [];
      },
      (categories) {
        _categories = categories;
      },
    );

    _isLoading = false;
    notifyListeners();
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) {
      return 'Server error occurred';
    } else if (failure is NetworkFailure) {
      return 'No internet connection';
    } else {
      return 'An unexpected error occurred';
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

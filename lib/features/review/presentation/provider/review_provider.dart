import 'package:flutter/material.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/review_entity.dart';
import '../../domain/repositories/review_repository.dart';
import '../../domain/usecases/get_product_reviews_usecase.dart';
import '../../domain/usecases/create_review_usecase.dart';

class ReviewProvider with ChangeNotifier {
  final GetProductReviewsUseCase getProductReviewsUseCase;
  final CreateReviewUseCase createReviewUseCase;
  final ReviewRepository reviewRepository;

  ReviewProvider({
    required this.getProductReviewsUseCase,
    required this.createReviewUseCase,
    required this.reviewRepository,
  });

  // State
  final Map<int, List<ReviewEntity>> _reviewsByProduct = {};
  bool _isLoading = false;
  bool _isCreatingReview = false;
  String? _error;

  // Getters
  List<ReviewEntity> getProductReviews(int productId) =>
      _reviewsByProduct[productId] ?? [];
  bool get isLoading => _isLoading;
  bool get isCreatingReview => _isCreatingReview;
  String? get error => _error;

  // Get average rating for a product
  double getAverageRating(int productId) {
    final reviews = getProductReviews(productId);
    if (reviews.isEmpty) return 0.0;
    final sum = reviews.fold(0.0, (sum, review) => sum + review.rating);
    return sum / reviews.length;
  }

  // Get total number of reviews for a product
  int getReviewCount(int productId) => getProductReviews(productId).length;

  // Load reviews for a specific product
  Future<void> loadProductReviews(int productId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await getProductReviewsUseCase(
        GetProductReviewsParams(productId: productId));

    result.fold(
      (failure) {
        _error = _mapFailureToMessage(failure);
      },
      (reviews) {
        _reviewsByProduct[productId] = reviews;
        _error = null;
      },
    );

    _isLoading = false;
    notifyListeners();
  }

  // Create a new review
  Future<bool> createReview({
    required int productId,
    required double rating,
    required String comment,
  }) async {
    _isCreatingReview = true;
    _error = null;
    notifyListeners();

    final result = await createReviewUseCase(CreateReviewParams(
      productId: productId,
      rating: rating,
      comment: comment,
    ));

    bool success = false;
    result.fold(
      (failure) {
        _error = _mapFailureToMessage(failure);
        success = false;
      },
      (newReview) {
        // Add the new review to the list for this product
        final currentReviews = _reviewsByProduct[productId] ?? [];
        _reviewsByProduct[productId] = [newReview, ...currentReviews];
        _error = null;
        success = true;
      },
    );

    _isCreatingReview = false;
    notifyListeners();
    return success;
  }

  // Check if user can review a product (hasn't reviewed already)
  bool canUserReview(int productId, int userId) {
    final productReviews = _reviewsByProduct[productId] ?? [];
    return !productReviews.any((review) => review.userId == userId);
  }

  // Get user's review for a product
  ReviewEntity? getUserReview(int productId, int userId) {
    final productReviews = _reviewsByProduct[productId] ?? [];
    try {
      return productReviews.firstWhere((review) => review.userId == userId);
    } catch (_) {
      return null;
    }
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Clear reviews for all products (useful when logging out)
  void clearAllReviews() {
    _reviewsByProduct.clear();
    _error = null;
    notifyListeners();
  }

  // Refresh reviews for a specific product
  Future<void> refreshProductReviews(int productId) async {
    await loadProductReviews(productId);
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) {
      return failure.message;
    } else if (failure is NetworkFailure) {
      return failure.message;
    } else {
      return 'An unexpected error occurred';
    }
  }
}

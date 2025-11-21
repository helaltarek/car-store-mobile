import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/review_entity.dart';

abstract class ReviewRepository {
  // Get all reviews for a specific product
  Future<Either<Failure, List<ReviewEntity>>> getProductReviews(int productId);

  // Create a new review
  Future<Either<Failure, ReviewEntity>> createReview({
    required int productId,
    required double rating,
    required String comment,
  });

  // Update an existing review
  Future<Either<Failure, ReviewEntity>> updateReview({
    required int reviewId,
    required double rating,
    required String comment,
  });

  // Delete a review
  Future<Either<Failure, bool>> deleteReview(int reviewId);

  // Get user's review for a product (for editing)
  Future<Either<Failure, ReviewEntity?>> getUserReviewForProduct(int productId);
}

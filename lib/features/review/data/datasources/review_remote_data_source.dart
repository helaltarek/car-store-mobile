import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/entities/review_entity.dart';

abstract class ReviewRemoteDataSource {
  Future<List<ReviewEntity>> getProductReviews(int productId);
  Future<ReviewEntity> createReview(
      int productId, double rating, String comment);
  Future<ReviewEntity> updateReview(
      int reviewId, double rating, String comment);
  Future<void> deleteReview(int reviewId);
  Future<ReviewEntity?> getUserReviewForProduct(int productId);
}

class ReviewRemoteDataSourceImpl implements ReviewRemoteDataSource {
  final ApiClient apiClient;

  ReviewRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<ReviewEntity>> getProductReviews(int productId) async {
    try {
      final response = await apiClient.get('/products/$productId/reviews');
      final data = response as Map<String, dynamic>;

      if (data['success'] == true) {
        return (data['data'] as List)
            .map((review) => ReviewEntity.fromJson(review))
            .toList();
      } else {
        throw ServerException(data['message'] ?? 'Failed to load reviews');
      }
    } catch (e) {
      throw ServerException('Failed to load reviews: $e');
    }
  }

  @override
  Future<ReviewEntity> createReview(
      int productId, double rating, String comment) async {
    try {
      final response = await apiClient.post('/reviews', {
        'product_id': productId,
        'rating': rating,
        'comment': comment,
      });

      final data = response as Map<String, dynamic>;

      if (data['success'] == true) {
        return ReviewEntity.fromJson(data['data']);
      } else {
        throw ServerException(data['message'] ?? 'Failed to create review');
      }
    } catch (e) {
      throw ServerException('Failed to create review: $e');
    }
  }

  @override
  Future<ReviewEntity> updateReview(
      int reviewId, double rating, String comment) async {
    try {
      final response = await apiClient.put('/reviews/$reviewId', {
        'rating': rating,
        'comment': comment,
      });

      final data = response as Map<String, dynamic>;

      if (data['success'] == true) {
        return ReviewEntity.fromJson(data['data']);
      } else {
        throw ServerException(data['message'] ?? 'Failed to update review');
      }
    } catch (e) {
      throw ServerException('Failed to update review: $e');
    }
  }

  @override
  Future<void> deleteReview(int reviewId) async {
    try {
      final response = await apiClient.delete('/reviews/$reviewId');
      final data = response as Map<String, dynamic>;

      if (data['success'] != true) {
        throw ServerException(data['message'] ?? 'Failed to delete review');
      }
    } catch (e) {
      throw ServerException('Failed to delete review: $e');
    }
  }

  @override
  Future<ReviewEntity?> getUserReviewForProduct(int productId) async {
    try {
      final response =
          await apiClient.get('/products/$productId/my-review');
      final data = response as Map<String, dynamic>;

      if (data['success'] == true && data['data'] != null) {
        return ReviewEntity.fromJson(data['data']);
      } else {
        return null;
      }
    } catch (e) {
      // If endpoint doesn't exist or user hasn't reviewed, return null
      return null;
    }
  }
}

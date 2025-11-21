import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/review_entity.dart';
import '../repositories/review_repository.dart';

class GetProductReviewsUseCase implements UseCase<List<ReviewEntity>, GetProductReviewsParams> {
  final ReviewRepository repository;

  GetProductReviewsUseCase(this.repository);

  @override
  Future<Either<Failure, List<ReviewEntity>>> call(GetProductReviewsParams params) async {
    return await repository.getProductReviews(params.productId);
  }
}

class GetProductReviewsParams extends Equatable {
  final int productId;

  const GetProductReviewsParams({required this.productId});

  @override
  List<Object?> get props => [productId];
}

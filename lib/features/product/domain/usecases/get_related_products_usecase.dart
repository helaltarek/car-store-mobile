import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

class GetRelatedProductsUseCase {
  final ProductRepository repository;

  GetRelatedProductsUseCase(this.repository);

  Future<Either<Failure, List<ProductEntity>>> call(int productId,
      {int? limit}) async {
    return await repository.getRelatedProducts(productId, limit: limit);
  }
}

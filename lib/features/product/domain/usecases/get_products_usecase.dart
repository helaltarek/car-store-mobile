import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

class GetProductsUseCase {
  final ProductRepository repository;

  GetProductsUseCase(this.repository);

  Future<Either<Failure, List<ProductEntity>>> call({
    String? search,
    int? categoryId,
    int? userId,
    bool? activeOnly,
    int? page,
    int? perPage,
  }) async {
    return await repository.getProducts(
      search: search,
      categoryId: categoryId,
      userId: userId,
      activeOnly: activeOnly,
      page: page,
      perPage: perPage,
    );
  }
}

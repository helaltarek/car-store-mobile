import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

class CreateProductUseCase {
  final ProductRepository repository;

  CreateProductUseCase(this.repository);

  Future<Either<Failure, ProductEntity>> call({
    required String name,
    String? description,
    required double price,
    required int stockQuantity,
    String? imageUrl,
    required int categoryId,
  }) async {
    return await repository.createProduct(
      name: name,
      description: description,
      price: price,
      stockQuantity: stockQuantity,
      imageUrl: imageUrl,
      categoryId: categoryId,
    );
  }
}

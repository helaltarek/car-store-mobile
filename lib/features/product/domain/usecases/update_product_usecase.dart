import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

class UpdateProductUseCase {
  final ProductRepository repository;

  UpdateProductUseCase(this.repository);

  Future<Either<Failure, ProductEntity>> call({
    required int id,
    String? name,
    String? description,
    double? price,
    int? stockQuantity,
    String? imageUrl,
    int? categoryId,
    bool? isActive,
  }) async {
    return await repository.updateProduct(
      id: id,
      name: name,
      description: description,
      price: price,
      stockQuantity: stockQuantity,
      imageUrl: imageUrl,
      categoryId: categoryId,
      isActive: isActive,
    );
  }
}

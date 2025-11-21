import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/product_entity.dart';

abstract class ProductRepository {
  // Get all products with optional filters
  Future<Either<Failure, List<ProductEntity>>> getProducts({
    String? search,
    int? categoryId,
    int? userId,
    bool? activeOnly,
    int? page,
    int? perPage,
  });

  // Get product by ID
  Future<Either<Failure, ProductEntity>> getProduct(int id);

  // Get related products
  Future<Either<Failure, List<ProductEntity>>> getRelatedProducts(int productId,
      {int? limit});

  // Create new product
  Future<Either<Failure, ProductEntity>> createProduct({
    required String name,
    String? description,
    required double price,
    required int stockQuantity,
    String? imageUrl,
    required int categoryId,
  });

  // Update product
  Future<Either<Failure, ProductEntity>> updateProduct({
    required int id,
    String? name,
    String? description,
    double? price,
    int? stockQuantity,
    String? imageUrl,
    int? categoryId,
    bool? isActive,
  });

  // Delete product
  Future<Either<Failure, bool>> deleteProduct(int id);
}

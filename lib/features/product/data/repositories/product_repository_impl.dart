import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_data_source.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  ProductRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<ProductEntity>>> getProducts({
    String? search,
    int? categoryId,
    int? userId,
    bool? activeOnly,
    int? page,
    int? perPage,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final products = await remoteDataSource.getProducts(
          search: search,
          categoryId: categoryId,
          userId: userId,
          activeOnly: activeOnly,
          page: page,
          perPage: perPage,
        );
        return Right(products);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on NetworkException catch (e) {
        return Left(NetworkFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, ProductEntity>> getProduct(int id) async {
    if (await networkInfo.isConnected) {
      try {
        final product = await remoteDataSource.getProduct(id);
        return Right(product);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on NetworkException catch (e) {
        return Left(NetworkFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getRelatedProducts(int productId,
      {int? limit}) async {
    if (await networkInfo.isConnected) {
      try {
        final products =
            await remoteDataSource.getRelatedProducts(productId, limit: limit);
        return Right(products);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on NetworkException catch (e) {
        return Left(NetworkFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, ProductEntity>> createProduct({
    required String name,
    String? description,
    required double price,
    required int stockQuantity,
    String? imageUrl,
    required int categoryId,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final product = await remoteDataSource.createProduct(
          name: name,
          description: description,
          price: price,
          stockQuantity: stockQuantity,
          imageUrl: imageUrl,
          categoryId: categoryId,
        );
        return Right(product);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on NetworkException catch (e) {
        return Left(NetworkFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, ProductEntity>> updateProduct({
    required int id,
    String? name,
    String? description,
    double? price,
    int? stockQuantity,
    String? imageUrl,
    int? categoryId,
    bool? isActive,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final product = await remoteDataSource.updateProduct(
          id: id,
          name: name,
          description: description,
          price: price,
          stockQuantity: stockQuantity,
          imageUrl: imageUrl,
          categoryId: categoryId,
          isActive: isActive,
        );
        return Right(product);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on NetworkException catch (e) {
        return Left(NetworkFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, bool>> deleteProduct(int id) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.deleteProduct(id);
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on NetworkException catch (e) {
        return Left(NetworkFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }
}

import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/store_entity.dart';
import '../../domain/repositories/store_repository.dart';
import '../datasources/store_remote_data_source.dart';
import '../models/store_model.dart';

class StoreRepositoryImpl implements StoreRepository {
  final StoreRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  StoreRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<StoreEntity>>> getStores({
    String? search,
    bool? verifiedOnly,
    bool? activeOnly,
    int? page,
    int? perPage,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final stores = await remoteDataSource.getStores(
          search: search,
          verifiedOnly: verifiedOnly,
          activeOnly: activeOnly,
          page: page,
          perPage: perPage,
        );
        return Right(stores);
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
  Future<Either<Failure, StoreEntity>> getStore(int id) async {
    if (await networkInfo.isConnected) {
      try {
        final store = await remoteDataSource.getStore(id);
        return Right(store);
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
  Future<Either<Failure, StoreEntity>> createStore({
    required String name,
    String? description,
    String? logoUrl,
    String? coverImageUrl,
    String? phone,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? openingTime,
    String? closingTime,
    List<String>? workingDays,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final store = await remoteDataSource.createStore(
          name: name,
          description: description,
          logoUrl: logoUrl,
          coverImageUrl: coverImageUrl,
          phone: phone,
          email: email,
          address: address,
          latitude: latitude,
          longitude: longitude,
          openingTime: openingTime,
          closingTime: closingTime,
          workingDays: workingDays,
        );
        return Right(store);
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
  Future<Either<Failure, StoreEntity>> updateStore({
    required int id,
    String? name,
    String? description,
    String? logoUrl,
    String? coverImageUrl,
    String? phone,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? openingTime,
    String? closingTime,
    List<String>? workingDays,
    bool? isActive,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final store = await remoteDataSource.updateStore(
          id: id,
          name: name,
          description: description,
          logoUrl: logoUrl,
          coverImageUrl: coverImageUrl,
          phone: phone,
          email: email,
          address: address,
          latitude: latitude,
          longitude: longitude,
          openingTime: openingTime,
          closingTime: closingTime,
          workingDays: workingDays,
          isActive: isActive,
        );
        return Right(store);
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
  Future<Either<Failure, bool>> deleteStore(int id) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.deleteStore(id);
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

  @override
  Future<Either<Failure, StoreEntity>> verifyStore(int id) async {
    if (await networkInfo.isConnected) {
      try {
        final store = await remoteDataSource.verifyStore(id);
        return Right(store);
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

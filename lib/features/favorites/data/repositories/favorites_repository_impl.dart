import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/favorite_entity.dart';
import '../../domain/repositories/favorites_repository.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final ApiClient apiClient;
  final NetworkInfo networkInfo;

  FavoritesRepositoryImpl({
    required this.apiClient,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<FavoriteEntity>>> getFavorites() async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure('No internet connection'));
    }

    try {
      final response = await apiClient.get('/favorites');

      final data = response['data'] as List;
      final favorites =
          data.map((item) => FavoriteEntity.fromJson(item)).toList();
      return Right(favorites);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, FavoriteEntity>> addToFavorites({
    required int favoritableId,
    required String favoritableType,
  }) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure('No internet connection'));
    }

    try {
      final response = await apiClient.post('/favorites', {
        'favoritable_id': favoritableId,
        'favoritable_type': favoritableType,
      });

      final favorite = FavoriteEntity.fromJson(response['data']);
      return Right(favorite);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, bool>> removeFromFavorites(int favoriteId) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure('No internet connection'));
    }

    try {
      await apiClient.delete('/favorites/$favoriteId');
      return const Right(true);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, bool>> checkIsFavorited({
    required int favoritableId,
    required String favoritableType,
  }) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure('No internet connection'));
    }

    try {
      final response = await apiClient.post('/favorites/check', {
        'favoritable_id': favoritableId,
        'favoritable_type': favoritableType,
      });

      final isFavorited = response['data']['is_favorited'] as bool;
      return Right(isFavorited);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error occurred'));
    }
  }
}

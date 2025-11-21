import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/favorite_entity.dart';

abstract class FavoritesRepository {
  Future<Either<Failure, List<FavoriteEntity>>> getFavorites();
  Future<Either<Failure, FavoriteEntity>> addToFavorites({
    required int favoritableId,
    required String favoritableType,
  });
  Future<Either<Failure, bool>> removeFromFavorites(int favoriteId);
  Future<Either<Failure, bool>> checkIsFavorited({
    required int favoritableId,
    required String favoritableType,
  });
}

import 'package:flutter/material.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/favorite_entity.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../../domain/usecases/get_favorites_usecase.dart';

class FavoritesProvider with ChangeNotifier {
  final GetFavoritesUseCase getFavoritesUseCase;
  final FavoritesRepository favoritesRepository;

  FavoritesProvider({
    required this.getFavoritesUseCase,
    required this.favoritesRepository,
  });

  List<FavoriteEntity> _favorites = [];
  bool _isLoading = false;
  String? _error;

  List<FavoriteEntity> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadFavorites() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await getFavoritesUseCase(const NoParams());

    result.fold(
      (failure) {
        _error = _mapFailureToMessage(failure);
        _favorites = [];
      },
      (favorites) {
        _favorites = favorites;
        _error = null;
      },
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addToFavorites(int favoritableId, String favoritableType) async {
    final result = await favoritesRepository.addToFavorites(
      favoritableId: favoritableId,
      favoritableType: favoritableType,
    );

    result.fold(
      (failure) {
        _error = _mapFailureToMessage(failure);
      },
      (favorite) {
        // Reload favorites to get updated list
        loadFavorites();
      },
    );

    notifyListeners();
  }

  Future<void> removeFromFavorites(int favoriteId) async {
    final result = await favoritesRepository.removeFromFavorites(favoriteId);

    result.fold(
      (failure) {
        _error = _mapFailureToMessage(failure);
      },
      (success) {
        // Reload favorites to get updated list
        loadFavorites();
      },
    );

    notifyListeners();
  }

  Future<bool> checkIsFavorited(
      int favoritableId, String favoritableType) async {
    final result = await favoritesRepository.checkIsFavorited(
      favoritableId: favoritableId,
      favoritableType: favoritableType,
    );

    return result.fold(
      (failure) => false,
      (isFavorited) => isFavorited,
    );
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) {
      return failure.message;
    } else if (failure is NetworkFailure) {
      return failure.message;
    } else {
      return 'An unexpected error occurred';
    }
  }
}

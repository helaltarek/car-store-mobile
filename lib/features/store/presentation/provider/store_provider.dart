import 'package:flutter/material.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/services/auth_service.dart';
import '../../domain/entities/store_entity.dart';
import '../../domain/usecases/get_stores_usecase.dart';

class StoreProvider with ChangeNotifier {
  final GetStoresUseCase getStoresUseCase;

  StoreProvider({
    required this.getStoresUseCase,
  });

  final List<StoreEntity> _stores = [];
  bool _isLoading = false;
  bool _isLoadingMore = false;
  String? _error;
  String _searchQuery = '';
  int _currentPage = 1;
  bool _hasMore = true;
  static const int _perPage = 10;

  List<StoreEntity> get stores => List.unmodifiable(_stores);
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  String? get error => _error;
  String get searchQuery => _searchQuery;
  bool get hasMore => _hasMore;

  List<StoreEntity> get filteredStores {
    if (_searchQuery.isEmpty) {
      return _stores;
    }
    return _stores
        .where((store) =>
            store.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            (store.description
                    ?.toLowerCase()
                    .contains(_searchQuery.toLowerCase()) ??
                false))
        .toList();
  }

  Future<void> loadStores(BuildContext context, {bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _stores.clear();
      _hasMore = true;
    }

    if (_isLoading || !_hasMore) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await getStoresUseCase.call(
        search: _searchQuery.isNotEmpty ? _searchQuery : null,
        page: _currentPage,
        perPage: _perPage,
      );

      result.fold(
        (failure) {
          _error = failure.message;
          _isLoading = false;
          notifyListeners();
        },
        (stores) {
          if (stores.length < _perPage) {
            _hasMore = false;
          }
          _stores.addAll(stores);
          _currentPage++;
          _isLoading = false;
          notifyListeners();
        },
      );
    } on AuthenticationException catch (e) {
      _isLoading = false;
       AuthService.handleAuthenticationError(context);
      notifyListeners();
    } catch (e) {
      _error = 'حدث خطأ في تحميل المتاجر';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMoreStores() async {
    if (_isLoadingMore || !_hasMore || _isLoading) return;

    _isLoadingMore = true;
    notifyListeners();

    final result = await getStoresUseCase.call(
      search: _searchQuery.isNotEmpty ? _searchQuery : null,
      page: _currentPage,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        _error = failure.message;
        _isLoadingMore = false;
        notifyListeners();
      },
      (stores) {
        if (stores.length < _perPage) {
          _hasMore = false;
        }
        _stores.addAll(stores);
        _currentPage++;
        _isLoadingMore = false;
        notifyListeners();
      },
    );
  }

  void setSearchQuery(String query, BuildContext context) {
    _searchQuery = query;
    // Don't call loadStores here, the callers should handle the refresh
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

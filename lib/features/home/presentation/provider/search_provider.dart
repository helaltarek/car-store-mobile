import 'package:flutter/material.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/usecases/search_usecase.dart';

class SearchProvider with ChangeNotifier {
  final SearchUseCase searchUseCase;

  SearchProvider(this.searchUseCase);

  bool _isLoading = false;
  String? _error;
  Map<String, dynamic>? _searchResults;

  bool get isLoading => _isLoading;
  String? get error => _error;
  Map<String, dynamic>? get searchResults => _searchResults;

  List<dynamic> get products => _searchResults?['products'] ?? [];
  List<dynamic> get stores => _searchResults?['stores'] ?? [];
  List<dynamic> get companies => _searchResults?['companies'] ?? [];
  List<dynamic> get services => _searchResults?['services'] ?? [];

  Future<void> search(String query) async {
    if (query.isEmpty) {
      _searchResults = null;
      notifyListeners();
      return;
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await searchUseCase.call(query);

    result.fold(
      (failure) {
        _error = _mapFailureToMessage(failure);
        _searchResults = null;
      },
      (results) {
        _searchResults = results;
        _error = null;
      },
    );

    _isLoading = false;
    notifyListeners();
  }

  void clearSearch() {
    _searchResults = null;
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

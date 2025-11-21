import 'package:flutter/material.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/company_entity.dart';
import '../../domain/usecases/get_companies_usecase.dart';

class CompanyProvider with ChangeNotifier {
  final GetCompaniesUseCase getCompaniesUseCase;

  CompanyProvider({
    required this.getCompaniesUseCase,
  });

  final List<CompanyEntity> _companies = [];
  bool _isLoading = false;
  bool _isLoadingMore = false;
  String? _error;
  String _searchQuery = '';
  int _currentPage = 1;
  bool _hasMore = true;
  static const int _perPage = 10;

  List<CompanyEntity> get companies => List.unmodifiable(_companies);
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  String? get error => _error;
  String get searchQuery => _searchQuery;
  bool get hasMore => _hasMore;

  List<CompanyEntity> get filteredCompanies {
    if (_searchQuery.isEmpty) {
      return _companies;
    }
    return _companies
        .where((company) =>
            company.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            (company.description
                    ?.toLowerCase()
                    .contains(_searchQuery.toLowerCase()) ??
                false))
        .toList();
  }

  Future<void> loadCompanies({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _companies.clear();
      _hasMore = true;
    }

    if (_isLoading || !_hasMore) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await getCompaniesUseCase.call(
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
      (companies) {
        if (companies.length < _perPage) {
          _hasMore = false;
        }
        _companies.addAll(companies);
        _currentPage++;
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  Future<void> loadMoreCompanies() async {
    if (_isLoadingMore || !_hasMore || _isLoading) return;

    _isLoadingMore = true;
    notifyListeners();

    final result = await getCompaniesUseCase.call(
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
      (companies) {
        if (companies.length < _perPage) {
          _hasMore = false;
        }
        _companies.addAll(companies);
        _currentPage++;
        _isLoadingMore = false;
        notifyListeners();
      },
    );
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    loadCompanies(refresh: true);
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

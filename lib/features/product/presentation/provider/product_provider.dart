import 'package:flutter/material.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/services/auth_service.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/usecases/get_products_usecase.dart';
import '../../domain/usecases/get_related_products_usecase.dart';
import '../../../category/data/models/category.dart';

class ProductProvider with ChangeNotifier {
  final GetProductsUseCase getProductsUseCase;
  final GetRelatedProductsUseCase getRelatedProductsUseCase;

  ProductProvider({
    required this.getProductsUseCase,
    required this.getRelatedProductsUseCase,
  });

  final List<ProductEntity> _products = [];
  final List<Category> _categories = [];
  bool _isLoading = false;
  bool _isLoadingMore = false;
  String? _error;
  String? _selectedCategory;
  String _searchQuery = '';
  String _sortBy = 'name'; // name, price, newest
  bool _sortAscending = true;
  int _currentPage = 1;
  bool _hasMore = true;
  static const int _perPage = 10;
  bool _isInitialLoad = true;

  List<ProductEntity> get products => List.unmodifiable(_products);
  List<Category> get categories => List.unmodifiable(_categories);
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  String? get error => _error;
  String? get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  String get sortBy => _sortBy;
  bool get sortAscending => _sortAscending;
  bool get hasMore => _hasMore;

  List<ProductEntity> get filteredProducts {
    List<ProductEntity> filtered = _products;

    // Filter by category
    if (_selectedCategory != null) {
      filtered = filtered
          .where((product) => product.categoryName == _selectedCategory)
          .toList();
    }

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where((product) =>
              product.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              (product.description
                      ?.toLowerCase()
                      .contains(_searchQuery.toLowerCase()) ??
                  false))
          .toList();
    }

    // Sort products
    filtered.sort((a, b) {
      int comparison = 0;
      switch (_sortBy) {
        case 'name':
          comparison = a.name.compareTo(b.name);
          break;
        case 'price':
          comparison = a.price.compareTo(b.price);
          break;
        case 'newest':
          comparison = b.createdAt.compareTo(a.createdAt);
          break;
      }
      return _sortAscending ? comparison : -comparison;
    });

    return filtered;
  }

  Future<void> loadProducts([BuildContext? context]) async {
    _isLoading = true;
    _error = null;
    _currentPage = 1;
    _hasMore = true;
    _products.clear();
    notifyListeners();

    try {
      final result = await getProductsUseCase.call(
        search: _searchQuery.isNotEmpty ? _searchQuery : null,
        categoryId:
            _selectedCategory != null ? int.tryParse(_selectedCategory!) : null,
        activeOnly: true,
        page: _currentPage,
        perPage: _perPage,
      );

      result.fold(
        (failure) {
          _error = failure.message;
          _isLoading = false;
          notifyListeners();
        },
        (newProducts) {
          _products.addAll(newProducts);
          _hasMore = newProducts.length == _perPage;
          _isLoading = false;
          notifyListeners();
        },
      );
    } on AuthenticationException catch (e) {
      if (context != null) {
        AuthService.handleAuthenticationError(context);
      }
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMoreProducts() async {
    if (_isLoadingMore || !_hasMore) return;

    _isLoadingMore = true;
    _currentPage++;
    notifyListeners();

    final result = await getProductsUseCase.call(
      search: _searchQuery.isNotEmpty ? _searchQuery : null,
      categoryId:
          _selectedCategory != null ? int.tryParse(_selectedCategory!) : null,
      activeOnly: true,
      page: _currentPage,
      perPage: _perPage,
    );

    result.fold(
      (failure) {
        _error = failure.message;
        _currentPage--; // Revert page increment on error
        _isLoadingMore = false;
        notifyListeners();
      },
      (newProducts) {
        _products.addAll(newProducts);
        _hasMore = newProducts.length == _perPage;
        _isLoadingMore = false;
        notifyListeners();
      },
    );
  }

  Future<void> loadCategories() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // TODO: Implement actual API call to load categories
      await Future.delayed(
          const Duration(milliseconds: 500)); // Simulate API call

      // Mock data - replace with actual API call
      _categories.clear();
      _categories.addAll([
        Category(
          id: '1',
          name: 'Engine',
          description: 'Engine parts and components',
          iconUrl: 'https://example.com/engine-icon.png',
          imageUrl: 'https://example.com/engine-category.jpg',
          subcategories: ['Pistons', 'Valves', 'Timing Belts'],
          isActive: true,
          sortOrder: 1,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
        Category(
          id: '2',
          name: 'Brakes',
          description: 'Brake system components',
          iconUrl: 'https://example.com/brakes-icon.png',
          imageUrl: 'https://example.com/brakes-category.jpg',
          subcategories: ['Brake Pads', 'Rotors', 'Calipers'],
          isActive: true,
          sortOrder: 2,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
        Category(
          id: '3',
          name: 'Filters',
          description: 'Air, oil, and fuel filters',
          iconUrl: 'https://example.com/filters-icon.png',
          imageUrl: 'https://example.com/filters-category.jpg',
          subcategories: ['Oil Filters', 'Air Filters', 'Fuel Filters'],
          isActive: true,
          sortOrder: 3,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      ]);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<ProductEntity?> getProductById(String id) async {
    try {
      // First check if we already have it loaded
      final existingProduct =
          _products.firstWhere((product) => product.id == int.parse(id));
      return existingProduct;
    } catch (e) {
      // If not found locally, try to fetch from API
      try {
        // TODO: Implement actual API call to get single product
        await Future.delayed(
            const Duration(milliseconds: 500)); // Simulate API call
        // Mock response - in real app, this would be an API call
        return null;
      } catch (e) {
        _error = e.toString();
        notifyListeners();
        return null;
      }
    }
  }

  void setSelectedCategory(String? category) {
    _selectedCategory = category;
    // Reload products when category changes
    loadProducts();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    // Reload products when search changes
    loadProducts();
  }

  void setSorting(String sortBy, {bool? ascending}) {
    _sortBy = sortBy;
    if (ascending != null) {
      _sortAscending = ascending;
    }
    // Reload products when sorting changes
    loadProducts();
  }

  void clearFilters() {
    _selectedCategory = null;
    _searchQuery = '';
    // Reload products when filters are cleared
    loadProducts();
  }

  Future<List<ProductEntity>> getRelatedProducts(int productId,
      {int? limit}) async {
    final result =
        await getRelatedProductsUseCase.call(productId, limit: limit);
    return result.fold(
      (failure) {
        _error = failure.message;
        notifyListeners();
        return [];
      },
      (products) => products,
    );
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

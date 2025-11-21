import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../models/service.dart';
import '../models/trader.dart';
import '../services/api_service.dart';

class ServiceProvider with ChangeNotifier {
  final List<Service> _services = [];
  final List<Trader> _traders = [];
  bool _isLoading = false;
  String? _error;
  String? _selectedCategory;
  String _searchQuery = '';
  String _sortBy = 'name'; // name, price, rating, duration
  bool _sortAscending = true;

  // API Configuration
  static const String baseUrl = ApiService.baseUrl;
  static const String? _authToken = null; // For authenticated requests

  List<Service> get services => List.unmodifiable(_services);
  List<Trader> get traders => List.unmodifiable(_traders);
  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  String get sortBy => _sortBy;
  bool get sortAscending => _sortAscending;

  List<Service> get filteredServices {
    List<Service> filtered = _services;

    // Filter by category
    if (_selectedCategory != null) {
      filtered = filtered
          .where((service) => service.category == _selectedCategory)
          .toList();
    }

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where((service) =>
              service.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              service.description
                  .toLowerCase()
                  .contains(_searchQuery.toLowerCase()))
          .toList();
    }

    // Sort services
    filtered.sort((a, b) {
      int comparison = 0;
      switch (_sortBy) {
        case 'name':
          comparison = a.name.compareTo(b.name);
          break;
        case 'price':
          comparison = a.price.compareTo(b.price);
          break;
        case 'rating':
          comparison = a.rating.compareTo(b.rating);
          break;
        case 'duration':
          comparison = a.estimatedDuration.compareTo(b.estimatedDuration);
          break;
      }
      return _sortAscending ? comparison : -comparison;
    });

    return filtered;
  }

  Future<void> loadServices() async {
    debugPrint('ServiceProvider: Starting to load services...');
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final headers = await ApiService.getHeaders();
      debugPrint('ServiceProvider: Headers obtained');

      final url = '$baseUrl/services';
      debugPrint('ServiceProvider: Making request to: $url');

      final response = await http.get(
        Uri.parse(url),
        headers: headers,
      );

      debugPrint('ServiceProvider: Response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        debugPrint('ServiceProvider: Starting to decode response body...');

        try {
          final dynamic data = json.decode(response.body);
          debugPrint('ServiceProvider: Parsed response data type: ${data.runtimeType}');

          // Handle different response formats safely
          List<dynamic> servicesData = [];

          if (data is List) {
            // Direct array response
            servicesData = data;
            debugPrint('ServiceProvider: Response is direct array');
          } else if (data is Map) {
            // Object with data key
            servicesData = data['data'] is List ? data['data'] : [];
            debugPrint('ServiceProvider: Response is object with data key');
          } else if (data == null) {
            // Null response
            servicesData = [];
            debugPrint('ServiceProvider: Response is null');
          } else {
            debugPrint('ServiceProvider: Unexpected response type: ${data.runtimeType}');
            servicesData = [];
          }

          debugPrint('ServiceProvider: Services array length: ${servicesData.length}');

          _services.clear();

          if (servicesData.isNotEmpty) {
            debugPrint('ServiceProvider: Processing ${servicesData.length} services...');

            final List<Service> services = [];
            for (var i = 0; i < servicesData.length; i++) {
              try {
                final jsonData = servicesData[i];
                debugPrint('ServiceProvider: Processing service $i');
                if (jsonData is! Map<String, dynamic>) {
                  debugPrint('ServiceProvider: Skipping non-map service data');
                  continue;
                }
                final service = Service.fromJson(jsonData);
                services.add(service);
                debugPrint('ServiceProvider: Successfully processed service: ${service.name}');
              } catch (parsingError) {
                debugPrint('ServiceProvider: Error parsing service $i: $parsingError');
                continue; // Skip this service and continue
              }
            }

            _services.addAll(services);
            debugPrint('ServiceProvider: Successfully added ${services.length} services');

            // Log first service details safely
            if (services.isNotEmpty) {
              final firstService = services.first;
              debugPrint('ServiceProvider: First service - ID: ${firstService.id}, Name: ${firstService.name}, Price: ${firstService.price}');
            }
          } else {
            debugPrint('ServiceProvider: No services data found in response');
          }
        } catch (decodeError) {
          debugPrint('ServiceProvider: JSON decode error: $decodeError');
          debugPrint('ServiceProvider: Raw response body: ${response.body}');
        }
      } else {
        debugPrint('ServiceProvider: Failed response - Status: ${response.statusCode}');
        throw Exception('Failed to load services: ${response.statusCode}');
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      debugPrint('ServiceProvider: Exception caught: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadTraders() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('$baseUrl/traders'),
        headers: _authToken != null
            ? {
                'Authorization': 'Bearer $_authToken',
                'Accept': 'application/json'
              }
            : {'Accept': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body)['data'] ?? [];
        _traders.clear();
        _traders.addAll(data.map((json) => Trader.fromJson(json)).toList());
      } else {
        throw Exception('Failed to load traders: ${response.statusCode}');
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Service?> getServiceById(String id) async {
    try {
      // First check if we already have it loaded
      final existingService =
          _services.firstWhere((service) => service.id == id);
      return existingService;
    } catch (e) {
      // If not found locally, try to fetch from API
      try {
        final response = await http.get(
          Uri.parse('$baseUrl/services/$id'),
          headers: _authToken != null
              ? {
                  'Authorization': 'Bearer $_authToken',
                  'Accept': 'application/json'
                }
              : {'Accept': 'application/json'},
        );

        if (response.statusCode == 200) {
          final data = json.decode(response.body)['data'];
          if (data != null) {
            final service = Service.fromJson(data);
            _services.add(service); // Cache it locally
            return service;
          }
        }
        return null;
      } catch (e) {
        _error = e.toString();
        notifyListeners();
        return null;
      }
    }
  }

  Future<Trader?> getTraderById(String id) async {
    try {
      // First check if we already have it loaded
      final existingTrader = _traders.firstWhere((trader) => trader.id == id);
      return existingTrader;
    } catch (e) {
      // If not found locally, try to fetch from API
      try {
        final response = await http.get(
          Uri.parse('$baseUrl/traders/$id'),
          headers: _authToken != null
              ? {
                  'Authorization': 'Bearer $_authToken',
                  'Accept': 'application/json'
                }
              : {'Accept': 'application/json'},
        );

        if (response.statusCode == 200) {
          final data = json.decode(response.body)['data'];
          if (data != null) {
            final trader = Trader.fromJson(data);
            _traders.add(trader); // Cache it locally
            return trader;
          }
        }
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
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setSorting(String sortBy, {bool? ascending}) {
    _sortBy = sortBy;
    if (ascending != null) {
      _sortAscending = ascending;
    }
    notifyListeners();
  }

  void clearFilters() {
    _selectedCategory = null;
    _searchQuery = '';
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

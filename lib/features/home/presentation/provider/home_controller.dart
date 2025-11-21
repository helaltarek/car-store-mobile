import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../services/api_service.dart';

class HomeController extends ChangeNotifier {
  bool _isLoading = false;
  int _productCount = 0;

  bool get isLoading => _isLoading;
  int get productCount => _productCount;

  List<Map<String, dynamic>> _offers = [];
  List<Map<String, dynamic>> _campaigns = [];

  List<Map<String, dynamic>> get offers => _offers;
  List<Map<String, dynamic>> get campaigns => _campaigns;

  // Remove banners from HomeController as they are now handled by BannerProvider

  Future<void> loadHomeData() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Load offers from API
      await loadOffers();

      // Load campaigns from API
      await loadCampaigns();

      // Mock product count
      _productCount = 150; // Example count
    } catch (e) {
      debugPrint('Error loading home data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void refreshData() {
    loadHomeData();
  }

  Future<void> loadOffers() async {
    try {
      final response = await http.get(
        Uri.parse('${ApiService.baseUrl}/offers/active'),
        headers: await ApiService.getHeaders(auth: false),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          _offers = List<Map<String, dynamic>>.from(data['data']);
        } else {
          _offers = [];
        }
      } else {
        _offers = [];
      }
    } catch (e) {
      debugPrint('Error loading offers: $e');
      _offers = [];
    }
  }

  Future<void> loadCampaigns() async {
    try {
      final response = await http.get(
        Uri.parse('${ApiService.baseUrl}/campaigns/active'),
        headers: await ApiService.getHeaders(auth: false),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          _campaigns = List<Map<String, dynamic>>.from(data['data']);
        } else {
          _campaigns = [];
        }
      } else {
        _campaigns = [];
      }
    } catch (e) {
      debugPrint('Error loading campaigns: $e');
      _campaigns = [];
    }
  }

  final Map<String, dynamic> _specialOffer = {
    'title': 'Flash Sale!',
    'subtitle': 'Up to 50% off on selected auto parts',
    'buttonText': 'Shop Now',
    'route': 'productListing',
  };

  Map<String, dynamic> get specialOffer => _specialOffer;
}

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/errors/exceptions.dart';
import '../../../../services/api_service.dart';
import '../models/banner_model.dart';

abstract class BannerRemoteDataSource {
  Future<List<BannerModel>> getActiveBanners();
}

class BannerRemoteDataSourceImpl implements BannerRemoteDataSource {
  final http.Client client;

  BannerRemoteDataSourceImpl({required this.client});

  @override
  Future<List<BannerModel>> getActiveBanners() async {
    final response = await http.get(
      Uri.parse('${ApiService.baseUrl}/banners/active'),
      headers: await ApiService.getHeaders(auth: false),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['success'] == true) {
        final List<dynamic> bannersJson = data['data'];
        return bannersJson.map((json) => BannerModel.fromJson(json)).toList();
      } else {
        throw ServerException('Failed to load banners');
      }
    } else {
      throw ServerException('Server error: ${response.statusCode}');
    }
  }
}

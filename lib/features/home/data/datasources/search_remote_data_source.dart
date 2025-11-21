import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_client.dart';

abstract class SearchRemoteDataSource {
  Future<Map<String, dynamic>> search(String query);
}

class SearchRemoteDataSourceImpl implements SearchRemoteDataSource {
  final ApiClient client;

  SearchRemoteDataSourceImpl(this.client);

  @override
  Future<Map<String, dynamic>> search(String query) async {
    try {
      final response = await client.get('/search?q=$query');
      return response;
    } catch (e) {
      throw ServerException('Search failed');
    }
  }
}

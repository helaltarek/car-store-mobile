import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/entities/booking_entity.dart';

abstract class BookingRemoteDataSource {
  Future<List<BookingEntity>> getBookings({
    String? status,
    DateTime? scheduledFrom,
    DateTime? scheduledTo,
    int? page,
    int? perPage,
  });

  Future<BookingEntity> getBooking(int id);

  Future<BookingEntity> createBooking({
    required int serviceId,
    required DateTime scheduledAt,
    String? contactNumber,
    String? location,
    String? notes,
    List<String>? additionalServices,
  });

  Future<BookingEntity> updateBooking({
    required int id,
    DateTime? scheduledAt,
    String? contactNumber,
    String? location,
    String? notes,
    List<String>? additionalServices,
  });

  Future<bool> deleteBooking(int id);

  Future<BookingEntity> updateBookingStatus(int id, String status);
}

class BookingRemoteDataSourceImpl implements BookingRemoteDataSource {
  final ApiClient apiClient;

  BookingRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<BookingEntity>> getBookings({
    String? status,
    DateTime? scheduledFrom,
    DateTime? scheduledTo,
    int? page,
    int? perPage,
  }) async {
    try {
      final Map<String, String> queryParams = {};

      if (status != null && status.isNotEmpty) {
        queryParams['status'] = status;
      }
      if (scheduledFrom != null) {
        queryParams['scheduled_from'] = scheduledFrom.toIso8601String();
      }
      if (scheduledTo != null) {
        queryParams['scheduled_to'] = scheduledTo.toIso8601String();
      }
      if (page != null) {
        queryParams['page'] = page.toString();
      }
      if (perPage != null) {
        queryParams['per_page'] = perPage.toString();
      }

      final response = await apiClient.get(
        ApiConstants.bookingsEndpoint,
        queryParameters: queryParams,
      );

      final data = response['data'];
      if (data is List) {
        return data.map((json) => BookingEntity.fromJson(json)).toList();
      } else if (data is Map && data.containsKey('data')) {
        // Paginated response
        final bookings = data['data'] as List;
        return bookings.map((json) => BookingEntity.fromJson(json)).toList();
      } else {
        throw ServerException('Invalid response format');
      }
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }

  @override
  Future<BookingEntity> getBooking(int id) async {
    try {
      final response = await apiClient.get('${ApiConstants.bookingsEndpoint}/$id');
      return BookingEntity.fromJson(response['data']);
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }

  @override
  Future<BookingEntity> createBooking({
    required int serviceId,
    required DateTime scheduledAt,
    String? contactNumber,
    String? location,
    String? notes,
    List<String>? additionalServices,
  }) async {
    try {
      final Map<String, dynamic> body = {
        'service_id': serviceId,
        'scheduled_at': scheduledAt.toIso8601String(),
      };

      if (contactNumber != null) {
        body['contact_number'] = contactNumber;
      }
      if (location != null) {
        body['location'] = location;
      }
      if (notes != null) {
        body['notes'] = notes;
      }
      if (additionalServices != null) {
        body['additional_services'] = additionalServices;
      }

      final response = await apiClient.post(
        ApiConstants.bookingsEndpoint,
        body,
      );

      return BookingEntity.fromJson(response['data']);
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }

  @override
  Future<BookingEntity> updateBooking({
    required int id,
    DateTime? scheduledAt,
    String? contactNumber,
    String? location,
    String? notes,
    List<String>? additionalServices,
  }) async {
    try {
      final Map<String, dynamic> body = {};

      if (scheduledAt != null) {
        body['scheduled_at'] = scheduledAt.toIso8601String();
      }
      if (contactNumber != null) {
        body['contact_number'] = contactNumber;
      }
      if (location != null) {
        body['location'] = location;
      }
      if (notes != null) {
        body['notes'] = notes;
      }
      if (additionalServices != null) {
        body['additional_services'] = additionalServices;
      }

      final response = await apiClient.put(
        '${ApiConstants.bookingsEndpoint}/$id',
        body,
      );

      return BookingEntity.fromJson(response['data']);
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }

  @override
  Future<BookingEntity> updateBookingStatus(int id, String status) async {
    try {
      final response = await apiClient.post(
        '${ApiConstants.bookingsEndpoint}/$id/status',
        {'status': status},
      );

      return BookingEntity.fromJson(response['data']);
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }

  @override
  Future<bool> deleteBooking(int id) async {
    try {
      await apiClient.delete('${ApiConstants.bookingsEndpoint}/$id');
      return true;
    } catch (e) {
      if (e is ServerException) {
        rethrow;
      }
      throw ServerException('Network error: $e');
    }
  }
}

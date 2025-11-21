import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/store_entity.dart';

abstract class StoreRepository {
  // Get all stores with optional filters
  Future<Either<Failure, List<StoreEntity>>> getStores({
    String? search,
    bool? verifiedOnly,
    bool? activeOnly,
    int? page,
    int? perPage,
  });

  // Get store by ID
  Future<Either<Failure, StoreEntity>> getStore(int id);

  // Create new store
  Future<Either<Failure, StoreEntity>> createStore({
    required String name,
    String? description,
    String? logoUrl,
    String? coverImageUrl,
    String? phone,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? openingTime,
    String? closingTime,
    List<String>? workingDays,
  });

  // Update store
  Future<Either<Failure, StoreEntity>> updateStore({
    required int id,
    String? name,
    String? description,
    String? logoUrl,
    String? coverImageUrl,
    String? phone,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? openingTime,
    String? closingTime,
    List<String>? workingDays,
    bool? isActive,
  });

  // Delete store
  Future<Either<Failure, bool>> deleteStore(int id);

  // Verify store (admin only)
  Future<Either<Failure, StoreEntity>> verifyStore(int id);
}

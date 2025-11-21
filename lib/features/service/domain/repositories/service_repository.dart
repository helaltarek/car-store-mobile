import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/service_entity.dart';

abstract class ServiceRepository {
  Future<Either<Failure, List<ServiceEntity>>> getServices({
    String? search,
    String? category,
    String? sortBy,
    String? sortDirection,
  });

  Future<Either<Failure, ServiceEntity>> getService(int id);

  Future<Either<Failure, ServiceEntity>> createService({
    required String name,
    required String description,
    required double price,
    required String duration,
    required String category,
    List<String>? images,
  });

  Future<Either<Failure, ServiceEntity>> updateService({
    required int id,
    String? name,
    String? description,
    double? price,
    String? duration,
    String? category,
    List<String>? images,
  });

  Future<Either<Failure, bool>> deleteService(int id);
}

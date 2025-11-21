import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/vehicle_entity.dart';

abstract class VehicleRepository {
  Future<Either<Failure, List<VehicleEntity>>> getVehicles();
  Future<Either<Failure, VehicleEntity>> getVehicleById(int id);
  Future<Either<Failure, List<VehicleEntity>>> searchVehicles(String query);
}

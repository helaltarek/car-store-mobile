import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/vehicle_entity.dart';
import '../../domain/repositories/vehicle_repository.dart';
import '../datasources/vehicle_remote_data_source.dart';
import '../models/vehicle_model.dart';

class VehicleRepositoryImpl implements VehicleRepository {
  final VehicleRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  VehicleRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<VehicleEntity>>> getVehicles() async {
    if (await networkInfo.isConnected) {
      try {
        final vehicles = await remoteDataSource.getVehicles();
        return Right(vehicles.map((model) => model.toEntity()).toList());
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on Exception {
        return Left(ServerFailure('Unexpected error occurred'));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, VehicleEntity>> getVehicleById(int id) async {
    if (await networkInfo.isConnected) {
      try {
        final vehicle = await remoteDataSource.getVehicleById(id);
        return Right(vehicle.toEntity());
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on Exception {
        return Left(ServerFailure('Unexpected error occurred'));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, List<VehicleEntity>>> searchVehicles(String query) async {
    if (await networkInfo.isConnected) {
      try {
        final vehicles = await remoteDataSource.searchVehicles(query);
        return Right(vehicles.map((model) => model.toEntity()).toList());
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on Exception {
        return Left(ServerFailure('Unexpected error occurred'));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }
}

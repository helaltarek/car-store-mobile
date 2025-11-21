import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/vehicle_entity.dart';
import '../repositories/vehicle_repository.dart';

class GetVehiclesUseCase implements UseCase<List<VehicleEntity>, NoParams> {
  final VehicleRepository repository;

  GetVehiclesUseCase(this.repository);

  @override
  Future<Either<Failure, List<VehicleEntity>>> call(NoParams params) async {
    return await repository.getVehicles();
  }
}

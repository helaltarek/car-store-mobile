import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/service_entity.dart';
import '../repositories/service_repository.dart';

class GetServicesUseCase implements UseCase<List<ServiceEntity>, GetServicesParams> {
  final ServiceRepository repository;

  GetServicesUseCase(this.repository);

  @override
  Future<Either<Failure, List<ServiceEntity>>> call(GetServicesParams params) async {
    return await repository.getServices(
      category: params.category,
      search: params.search,
      sortBy: params.sortBy,
      sortDirection: params.sortDirection,
    );
  }
}

class GetServicesParams extends Equatable {
  final String? category;
  final String? search;
  final String? sortBy;
  final String? sortDirection;

  const GetServicesParams({
    this.category,
    this.search,
    this.sortBy = 'name',
    this.sortDirection = 'asc',
  });

  @override
  List<Object?> get props => [category, search, sortBy, sortDirection];
}

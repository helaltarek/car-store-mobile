import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/store_entity.dart';
import '../repositories/store_repository.dart';

class GetStoresUseCase {
  final StoreRepository repository;

  GetStoresUseCase(this.repository);

  Future<Either<Failure, List<StoreEntity>>> call({
    String? search,
    bool? verifiedOnly,
    bool? activeOnly,
    int? page,
    int? perPage,
  }) async {
    return await repository.getStores(
      search: search,
      verifiedOnly: verifiedOnly,
      activeOnly: activeOnly,
      page: page,
      perPage: perPage,
    );
  }
}

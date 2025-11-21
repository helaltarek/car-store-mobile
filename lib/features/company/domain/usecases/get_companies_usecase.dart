import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/company_entity.dart';
import '../repositories/company_repository.dart';

class GetCompaniesUseCase {
  final CompanyRepository repository;

  GetCompaniesUseCase(this.repository);

  Future<Either<Failure, List<CompanyEntity>>> call({
    String? search,
    bool? verifiedOnly,
    bool? activeOnly,
    int? page,
    int? perPage,
  }) async {
    return await repository.getCompanies(
      search: search,
      verifiedOnly: verifiedOnly,
      activeOnly: activeOnly,
      page: page,
      perPage: perPage,
    );
  }
}

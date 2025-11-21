import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/company_entity.dart';

abstract class CompanyRepository {
  // Get all companies with optional filters
  Future<Either<Failure, List<CompanyEntity>>> getCompanies({
    String? search,
    bool? verifiedOnly,
    bool? activeOnly,
    int? page,
    int? perPage,
  });

  // Get company by ID
  Future<Either<Failure, CompanyEntity>> getCompany(int id);

  // Create new company
  Future<Either<Failure, CompanyEntity>> createCompany({
    required String name,
    String? description,
    String? logoUrl,
    String? coverImageUrl,
    String? website,
    String? phone,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? industry,
    int? employeeCount,
    double? yearlyRevenue,
  });

  // Update company
  Future<Either<Failure, CompanyEntity>> updateCompany({
    required int id,
    String? name,
    String? description,
    String? logoUrl,
    String? coverImageUrl,
    String? website,
    String? phone,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? industry,
    int? employeeCount,
    double? yearlyRevenue,
    bool? isActive,
  });

  // Delete company
  Future<Either<Failure, bool>> deleteCompany(int id);

  // Verify company (admin only)
  Future<Either<Failure, CompanyEntity>> verifyCompany(int id);
}

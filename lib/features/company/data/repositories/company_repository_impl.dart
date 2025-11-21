import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/company_entity.dart';
import '../../domain/repositories/company_repository.dart';
import '../datasources/company_remote_data_source.dart';
import '../models/company_model.dart';

class CompanyRepositoryImpl implements CompanyRepository {
  final CompanyRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  CompanyRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<CompanyEntity>>> getCompanies({
    String? search,
    bool? verifiedOnly,
    bool? activeOnly,
    int? page,
    int? perPage,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final companies = await remoteDataSource.getCompanies(
          search: search,
          verifiedOnly: verifiedOnly,
          activeOnly: activeOnly,
          page: page,
          perPage: perPage,
        );
        return Right(companies);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on NetworkException catch (e) {
        return Left(NetworkFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, CompanyEntity>> getCompany(int id) async {
    if (await networkInfo.isConnected) {
      try {
        final company = await remoteDataSource.getCompany(id);
        return Right(company);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on NetworkException catch (e) {
        return Left(NetworkFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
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
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final company = await remoteDataSource.createCompany(
          name: name,
          description: description,
          logoUrl: logoUrl,
          coverImageUrl: coverImageUrl,
          website: website,
          phone: phone,
          email: email,
          address: address,
          latitude: latitude,
          longitude: longitude,
          industry: industry,
          employeeCount: employeeCount,
          yearlyRevenue: yearlyRevenue,
        );
        return Right(company);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on NetworkException catch (e) {
        return Left(NetworkFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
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
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final company = await remoteDataSource.updateCompany(
          id: id,
          name: name,
          description: description,
          logoUrl: logoUrl,
          coverImageUrl: coverImageUrl,
          website: website,
          phone: phone,
          email: email,
          address: address,
          latitude: latitude,
          longitude: longitude,
          industry: industry,
          employeeCount: employeeCount,
          yearlyRevenue: yearlyRevenue,
          isActive: isActive,
        );
        return Right(company);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on NetworkException catch (e) {
        return Left(NetworkFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, bool>> deleteCompany(int id) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.deleteCompany(id);
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on NetworkException catch (e) {
        return Left(NetworkFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, CompanyEntity>> verifyCompany(int id) async {
    if (await networkInfo.isConnected) {
      try {
        final company = await remoteDataSource.verifyCompany(id);
        return Right(company);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on NetworkException catch (e) {
        return Left(NetworkFailure(e.message));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }
}

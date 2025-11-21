import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../datasources/banner_remote_data_source.dart';
import '../models/banner_model.dart';
import '../../domain/entities/banner_entity.dart';
import '../../domain/repositories/banner_repository.dart';

class BannerRepositoryImpl implements BannerRepository {
  final BannerRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  BannerRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<BannerEntity>>> getActiveBanners() async {
    // if (await networkInfo.isConnected) {
      // try {
        final banners = await remoteDataSource.getActiveBanners();
        return Right(banners);
    //   } on ServerException catch (e) {
    //     return Left(ServerFailure(e.message));
    //   }
    // } else {
    //   return Left(NetworkFailure('No internet connection'));
    // }
  }
}

import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/banner_entity.dart';
import '../repositories/banner_repository.dart';

class GetBannersUseCase {
  final BannerRepository repository;

  GetBannersUseCase(this.repository);

  Future<Either<Failure, List<BannerEntity>>> call() async {
    return await repository.getActiveBanners();
  }
}

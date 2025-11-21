import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';

abstract class SearchRepository {
  Future<Either<Failure, Map<String, dynamic>>> search(String query);
}

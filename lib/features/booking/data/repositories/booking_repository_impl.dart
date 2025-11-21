import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/booking_entity.dart';
import '../../domain/repositories/booking_repository.dart';
import '../datasources/booking_remote_data_source.dart';

class BookingRepositoryImpl implements BookingRepository {
  final BookingRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  BookingRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<BookingEntity>>> getBookings({
    String? status,
    DateTime? scheduledFrom,
    DateTime? scheduledTo,
    int? page,
    int? perPage,
  }) async {
    try {
      if (await networkInfo.isConnected) {
        final bookings = await remoteDataSource.getBookings(
          status: status,
          scheduledFrom: scheduledFrom,
          scheduledTo: scheduledTo,
          page: page,
          perPage: perPage,
        );
        return Right(bookings);
      } else {
        return Left(NetworkFailure('No internet connection'));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, BookingEntity>> getBooking(int id) async {
    try {
      if (await networkInfo.isConnected) {
        final booking = await remoteDataSource.getBooking(id);
        return Right(booking);
      } else {
        return Left(NetworkFailure('No internet connection'));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, BookingEntity>> createBooking({
    required int serviceId,
    required DateTime scheduledAt,
    String? contactNumber,
    String? location,
    String? notes,
    List<String>? additionalServices,
  }) async {
    try {
      if (await networkInfo.isConnected) {
        final booking = await remoteDataSource.createBooking(
          serviceId: serviceId,
          scheduledAt: scheduledAt,
          contactNumber: contactNumber,
          location: location,
          notes: notes,
          additionalServices: additionalServices,
        );
        return Right(booking);
      } else {
        return Left(NetworkFailure('No internet connection'));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, BookingEntity>> updateBooking({
    required int id,
    DateTime? scheduledAt,
    String? contactNumber,
    String? location,
    String? notes,
    List<String>? additionalServices,
  }) async {
    try {
      if (await networkInfo.isConnected) {
        final booking = await remoteDataSource.updateBooking(
          id: id,
          scheduledAt: scheduledAt,
          contactNumber: contactNumber,
          location: location,
          notes: notes,
          additionalServices: additionalServices,
        );
        return Right(booking);
      } else {
        return Left(NetworkFailure('No internet connection'));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> deleteBooking(int id) async {
    try {
      if (await networkInfo.isConnected) {
        final result = await remoteDataSource.deleteBooking(id);
        return Right(result);
      } else {
        return Left(NetworkFailure('No internet connection'));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, BookingEntity>> updateBookingStatus(
      int id, String status) async {
    try {
      if (await networkInfo.isConnected) {
        final booking = await remoteDataSource.updateBookingStatus(id, status);
        return Right(booking);
      } else {
        return Left(NetworkFailure('No internet connection'));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}

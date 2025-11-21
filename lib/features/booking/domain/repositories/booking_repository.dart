import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/booking_entity.dart';

abstract class BookingRepository {
  Future<Either<Failure, List<BookingEntity>>> getBookings({
    String? status,
    DateTime? scheduledFrom,
    DateTime? scheduledTo,
    int? page,
    int? perPage,
  });

  Future<Either<Failure, BookingEntity>> getBooking(int id);

  Future<Either<Failure, BookingEntity>> createBooking({
    required int serviceId,
    required DateTime scheduledAt,
    String? contactNumber,
    String? location,
    String? notes,
    List<String>? additionalServices,
  });

  Future<Either<Failure, BookingEntity>> updateBooking({
    required int id,
    DateTime? scheduledAt,
    String? contactNumber,
    String? location,
    String? notes,
    List<String>? additionalServices,
  });

  Future<Either<Failure, bool>> deleteBooking(int id);

  Future<Either<Failure, BookingEntity>> updateBookingStatus(
      int id, String status);
}

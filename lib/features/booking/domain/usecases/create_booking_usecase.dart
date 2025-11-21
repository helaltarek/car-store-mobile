import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/booking_entity.dart';
import '../repositories/booking_repository.dart';

class CreateBookingUseCase implements UseCase<BookingEntity, CreateBookingParams> {
  final BookingRepository repository;

  CreateBookingUseCase(this.repository);

  @override
  Future<Either<Failure, BookingEntity>> call(CreateBookingParams params) async {
    return await repository.createBooking(
      serviceId: params.serviceId,
      scheduledAt: params.scheduledAt,
      contactNumber: params.contactNumber,
      location: params.location,
      notes: params.notes,
      additionalServices: params.additionalServices,
    );
  }
}

class CreateBookingParams extends Equatable {
  final int serviceId;
  final DateTime scheduledAt;
  final String? contactNumber;
  final String? location;
  final String? notes;
  final List<String>? additionalServices;

  const CreateBookingParams({
    required this.serviceId,
    required this.scheduledAt,
    this.contactNumber,
    this.location,
    this.notes,
    this.additionalServices,
  });

  @override
  List<Object?> get props => [
        serviceId,
        scheduledAt,
        contactNumber,
        location,
        notes,
        additionalServices,
      ];
}

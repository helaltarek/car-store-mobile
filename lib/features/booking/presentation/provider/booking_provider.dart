import 'package:flutter/material.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/usecases/create_booking_usecase.dart';
import '../../domain/entities/booking_entity.dart';

class BookingProvider extends ChangeNotifier {
  final CreateBookingUseCase createBookingUseCase;

  BookingProvider({
    required this.createBookingUseCase,
  });

  bool _isLoading = false;
  String? _error;
  BookingEntity? _createdBooking;

  bool get isLoading => _isLoading;
  String? get error => _error;
  BookingEntity? get createdBooking => _createdBooking;

  Future<bool> createBooking({
    required int serviceId,
    required DateTime scheduledAt,
    String? contactNumber,
    String? location,
    String? notes,
    List<String>? additionalServices,
  }) async {
    _isLoading = true;
    _error = null;
    _createdBooking = null;
    notifyListeners();

    final params = CreateBookingParams(
      serviceId: serviceId,
      scheduledAt: scheduledAt,
      contactNumber: contactNumber,
      location: location,
      notes: notes,
      additionalServices: additionalServices,
    );

    final result = await createBookingUseCase(params);

    return result.fold(
      (failure) {
        if (failure is ServerFailure) {
          _error = failure.message;
        } else if (failure is NetworkFailure) {
          _error = failure.message;
        } else {
          _error = 'حدث خطأ غير متوقع';
        }
        _isLoading = false;
        notifyListeners();
        return false;
      },
      (booking) {
        _createdBooking = booking;
        _isLoading = false;
        notifyListeners();
        return true;
      },
    );
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void clearCreatedBooking() {
    _createdBooking = null;
    notifyListeners();
  }
}

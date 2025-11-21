import 'package:flutter/material.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/vehicle_entity.dart';
import '../../domain/usecases/get_vehicles_usecase.dart';

class VehicleProvider with ChangeNotifier {
  final GetVehiclesUseCase getVehiclesUseCase;

  VehicleProvider({required this.getVehiclesUseCase});

  List<VehicleEntity> _vehicles = [];
  bool _isLoading = false;
  String? _error;

  List<VehicleEntity> get vehicles => List.unmodifiable(_vehicles);
  bool get isLoading => _isLoading;
  String? get error => _error;

  List<VehicleEntity> get filteredVehicles {
    return _vehicles.where((vehicle) => vehicle.isAvailable).toList();
  }

  Future<void> loadVehicles() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await getVehiclesUseCase(const NoParams());

    result.fold(
      (failure) {
        _error = failure.message;
        _vehicles = [];
      },
      (vehicles) {
        _vehicles = vehicles;
      },
    );

    _isLoading = false;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  VehicleEntity? getVehicleById(int id) {
    try {
      return _vehicles.firstWhere((vehicle) => vehicle.id == id);
    } catch (e) {
      return null;
    }
  }

  List<VehicleEntity> searchVehicles(String query) {
    if (query.isEmpty) {
      return filteredVehicles;
    }

    return filteredVehicles.where((vehicle) {
      final makeLower = vehicle.brand.toLowerCase();
      final modelLower = vehicle.model.toLowerCase();
      final queryLower = query.toLowerCase();

      return makeLower.contains(queryLower) || modelLower.contains(queryLower);
    }).toList();
  }
}

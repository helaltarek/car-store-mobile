import '../../domain/entities/vehicle_entity.dart';

class VehicleModel extends VehicleEntity {
  const VehicleModel({
    required super.id,
    required super.name,
    required super.description,
    required super.brand,
    required super.model,
    required super.year,
    required super.color,
    required super.price,
    required super.mileage,
    required super.fuelType,
    required super.transmission,
    required super.images,
    required super.isAvailable,
    required super.createdAt,
    required super.updatedAt,
  });

  factory VehicleModel.fromJson(Map<String, dynamic> json) {
    return VehicleModel(
      id: json['id'] ?? 0,
      name: '${json['make'] ?? ''} ${json['model'] ?? ''} ${json['year'] ?? ''}'.trim(),
      description: json['description'] ?? '',
      brand: json['make'] ?? '',
      model: json['model'] ?? '',
      year: json['year']?.toString() ?? '',
      color: '', // Color not in API, set empty
      price: (json['price'] ?? 0.0).toDouble(),
      mileage: json['mileage'] ?? 0,
      fuelType: json['fuel_type'] ?? '',
      transmission: json['transmission'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      isAvailable: json['condition'] != 'sold' && json['condition'] != null,
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'make': brand,
      'model': model,
      'year': year,
      'color': color,
      'price': price,
      'mileage': mileage,
      'fuel_type': fuelType,
      'transmission': transmission,
      'images': images,
      'condition': isAvailable ? 'available' : 'sold',
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  VehicleEntity toEntity() {
    return VehicleEntity(
      id: id,
      name: name,
      description: description,
      brand: brand,
      model: model,
      year: year,
      color: color,
      price: price,
      mileage: mileage,
      fuelType: fuelType,
      transmission: transmission,
      images: images,
      isAvailable: isAvailable,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

class VehicleEntity {
  final int id;
  final String name;
  final String description;
  final String brand;
  final String model;
  final String year;
  final String color;
  final double price;
  final int mileage;
  final String fuelType;
  final String transmission;
  final List<String> images;
  final bool isAvailable;
  final DateTime createdAt;
  final DateTime updatedAt;

  const VehicleEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.brand,
    required this.model,
    required this.year,
    required this.color,
    required this.price,
    required this.mileage,
    required this.fuelType,
    required this.transmission,
    required this.images,
    required this.isAvailable,
    required this.createdAt,
    required this.updatedAt,
  });

  factory VehicleEntity.empty() {
    return VehicleEntity(
      id: 0,
      name: '',
      description: '',
      brand: '',
      model: '',
      year: '',
      color: '',
      price: 0.0,
      mileage: 0,
      fuelType: '',
      transmission: '',
      images: [],
      isAvailable: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}

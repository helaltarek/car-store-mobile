import '../../../service/domain/entities/service_entity.dart';

class BookingEntity {
  final int id;
  final int userId;
  final int serviceId;
  final DateTime scheduledAt;
  final String status;
  final double totalPrice;
  final String? contactNumber;
  final String? location;
  final String? notes;
  final List<String>? additionalServices;
  final ServiceEntity? service;
  final UserEntity? user;
  final DateTime createdAt;
  final DateTime updatedAt;

  const BookingEntity({
    required this.id,
    required this.userId,
    required this.serviceId,
    required this.scheduledAt,
    required this.status,
    required this.totalPrice,
    this.contactNumber,
    this.location,
    this.notes,
    this.additionalServices,
    this.service,
    this.user,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BookingEntity.fromJson(Map<String, dynamic> json) {
    return BookingEntity(
      id: int.parse(json['id'].toString()),
      userId: int.parse(json['user_id'].toString()),
      serviceId: int.parse(json['service_id'].toString()),
      scheduledAt: DateTime.parse(json['scheduled_at'].toString()),
      status: json['status'] as String,
      totalPrice: double.parse(json['total_price'].toString()),
      contactNumber: json['contact_number'] as String?,
      location: json['location'] as String?,
      notes: json['notes'] as String?,
      additionalServices: json['additional_services'] != null
          ? List<String>.from(json['additional_services'])
          : null,
      service: json['service'] != null ? ServiceEntity.fromJson(json['service']) : null,
      user: json['user'] != null ? UserEntity.fromJson(json['user']) : null,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'service_id': serviceId,
      'scheduled_at': scheduledAt.toIso8601String(),
      'status': status,
      'total_price': totalPrice,
      'contact_number': contactNumber,
      'location': location,
      'notes': notes,
      'additional_services': additionalServices,
      'service': service?.toJson(),
      'user': user?.toJson(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  BookingEntity copyWith({
    int? id,
    int? userId,
    int? serviceId,
    DateTime? scheduledAt,
    String? status,
    double? totalPrice,
    String? contactNumber,
    String? location,
    String? notes,
    List<String>? additionalServices,
    ServiceEntity? service,
    UserEntity? user,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return BookingEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      serviceId: serviceId ?? this.serviceId,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      status: status ?? this.status,
      totalPrice: totalPrice ?? this.totalPrice,
      contactNumber: contactNumber ?? this.contactNumber,
      location: location ?? this.location,
      notes: notes ?? this.notes,
      additionalServices: additionalServices ?? this.additionalServices,
      service: service ?? this.service,
      user: user ?? this.user,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'BookingEntity(id: $id, serviceId: $serviceId, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BookingEntity && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  bool get isPending => status == 'pending';
  bool get isConfirmed => status == 'confirmed';
  bool get isCompleted => status == 'completed';
  bool get isCancelled => status == 'cancelled';
}

class UserEntity {
  final int id;
  final String name;
  final String email;
  final String? phone;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
  });

  factory UserEntity.fromJson(Map<String, dynamic> json) {
    return UserEntity(
      id: int.parse(json['id'].toString()),
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
    };
  }
}

class Trader {
  final String id;
  final String businessName;
  final String description;
  final String email;
  final String phoneNumber;
  final String? logoUrl;
  final List<String> businessImages;
  final String address;
  final double latitude;
  final double longitude;
  final List<String> categories;
  final double rating;
  final int reviewCount;
  final bool isVerified;
  final bool isActive;
  final Map<String, dynamic> businessHours;
  final List<String> services;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Map<String, dynamic>? additionalData;

  const Trader({
    required this.id,
    required this.businessName,
    required this.description,
    required this.email,
    required this.phoneNumber,
    this.logoUrl,
    required this.businessImages,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.categories,
    required this.rating,
    required this.reviewCount,
    required this.isVerified,
    required this.isActive,
    required this.businessHours,
    required this.services,
    required this.createdAt,
    required this.updatedAt,
    this.additionalData,
  });

  factory Trader.fromJson(Map<String, dynamic> json) {
    return Trader(
      id: json['id'] as String,
      businessName: json['businessName'] as String,
      description: json['description'] as String,
      email: json['email'] as String,
      phoneNumber: json['phoneNumber'] as String,
      logoUrl: json['logoUrl'] as String?,
      businessImages: List<String>.from(json['businessImages'] as List),
      address: json['address'] as String,
      latitude: json['latitude'] as double,
      longitude: json['longitude'] as double,
      categories: List<String>.from(json['categories'] as List),
      rating: json['rating'] as double,
      reviewCount: json['reviewCount'] as int,
      isVerified: json['isVerified'] as bool,
      isActive: json['isActive'] as bool,
      businessHours: Map<String, dynamic>.from(json['businessHours'] as Map),
      services: List<String>.from(json['services'] as List),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      additionalData: json['additionalData'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'businessName': businessName,
      'description': description,
      'email': email,
      'phoneNumber': phoneNumber,
      'logoUrl': logoUrl,
      'businessImages': businessImages,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'categories': categories,
      'rating': rating,
      'reviewCount': reviewCount,
      'isVerified': isVerified,
      'isActive': isActive,
      'businessHours': businessHours,
      'services': services,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'additionalData': additionalData,
    };
  }

  Trader copyWith({
    String? id,
    String? businessName,
    String? description,
    String? email,
    String? phoneNumber,
    String? logoUrl,
    List<String>? businessImages,
    String? address,
    double? latitude,
    double? longitude,
    List<String>? categories,
    double? rating,
    int? reviewCount,
    bool? isVerified,
    bool? isActive,
    Map<String, dynamic>? businessHours,
    List<String>? services,
    DateTime? createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? additionalData,
  }) {
    return Trader(
      id: id ?? this.id,
      businessName: businessName ?? this.businessName,
      description: description ?? this.description,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      logoUrl: logoUrl ?? this.logoUrl,
      businessImages: businessImages ?? this.businessImages,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      categories: categories ?? this.categories,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      isVerified: isVerified ?? this.isVerified,
      isActive: isActive ?? this.isActive,
      businessHours: businessHours ?? this.businessHours,
      services: services ?? this.services,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      additionalData: additionalData ?? this.additionalData,
    );
  }

  @override
  String toString() {
    return 'Trader(id: $id, businessName: $businessName, rating: $rating)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Trader && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

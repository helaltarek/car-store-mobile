class CompanyEntity {
  final int id;
  final String name;
  final String? description;
  final String? logoUrl;
  final String? coverImageUrl;
  final String? website;
  final String? phone;
  final String? email;
  final String? address;
  final double? latitude;
  final double? longitude;
  final String? industry;
  final int? employeeCount;
  final double? yearlyRevenue;
  final bool isVerified;
  final bool isActive;
  final int ownerId;
  final DateTime createdAt;
  final DateTime updatedAt;

  const CompanyEntity({
    required this.id,
    required this.name,
    this.description,
    this.logoUrl,
    this.coverImageUrl,
    this.website,
    this.phone,
    this.email,
    this.address,
    this.latitude,
    this.longitude,
    this.industry,
    this.employeeCount,
    this.yearlyRevenue,
    required this.isVerified,
    required this.isActive,
    required this.ownerId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CompanyEntity.fromJson(Map<String, dynamic> json) {
    return CompanyEntity(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String?,
      logoUrl: json['logo_url'] as String?,
      coverImageUrl: json['cover_image_url'] as String?,
      website: json['website'] as String?,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      address: json['address'] as String?,
      latitude: json['latitude'] != null ? json['latitude'] as double : null,
      longitude: json['longitude'] != null ? json['longitude'] as double : null,
      industry: json['industry'] as String?,
      employeeCount: json['employee_count'] as int?,
      yearlyRevenue: json['yearly_revenue'] != null
          ? json['yearly_revenue'] as double
          : null,
      isVerified: json['is_verified'] as bool? ?? false,
      isActive: json['is_active'] as bool? ?? true,
      ownerId: json['owner_id'] as int,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'logo_url': logoUrl,
      'cover_image_url': coverImageUrl,
      'website': website,
      'phone': phone,
      'email': email,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'industry': industry,
      'employee_count': employeeCount,
      'yearly_revenue': yearlyRevenue,
      'is_verified': isVerified,
      'is_active': isActive,
      'owner_id': ownerId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  CompanyEntity copyWith({
    int? id,
    String? name,
    String? description,
    String? logoUrl,
    String? coverImageUrl,
    String? website,
    String? phone,
    String? email,
    String? address,
    double? latitude,
    double? longitude,
    String? industry,
    int? employeeCount,
    double? yearlyRevenue,
    bool? isVerified,
    bool? isActive,
    int? ownerId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CompanyEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      logoUrl: logoUrl ?? this.logoUrl,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      website: website ?? this.website,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      industry: industry ?? this.industry,
      employeeCount: employeeCount ?? this.employeeCount,
      yearlyRevenue: yearlyRevenue ?? this.yearlyRevenue,
      isVerified: isVerified ?? this.isVerified,
      isActive: isActive ?? this.isActive,
      ownerId: ownerId ?? this.ownerId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class BannerEntity {
  final int id;
  final String title;
  final String description;
  final String imageUrl;
  final bool isActive;
  final int? linkedId;
  final String? linkedType;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const BannerEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.isActive,
    this.linkedId,
    this.linkedType,
    this.createdAt,
    this.updatedAt,
  });

  factory BannerEntity.fromJson(Map<String, dynamic> json) {
    return BannerEntity(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['image_url'] ?? '',
      isActive: json['is_active'] ?? true,
      linkedId: json['linked_id'],
      linkedType: json['linked_type'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image_url': imageUrl,
      'is_active': isActive,
      'linked_id': linkedId,
      'linked_type': linkedType,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}

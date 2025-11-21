class Service {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final List<String> images;
  final String category;
  final String traderId;
  final String traderName;
  final double rating;
  final int reviewCount;
  final bool isAvailable;
  final Duration estimatedDuration;
  final List<String> features;
  final Map<String, dynamic> pricing;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Service({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.images,
    required this.category,
    required this.traderId,
    required this.traderName,
    required this.rating,
    required this.reviewCount,
    required this.isAvailable,
    required this.estimatedDuration,
    required this.features,
    required this.pricing,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'].toString(),
      name: json['name'] as String,
      description: json['description'] as String,
      price: json['price'] is int ? (json['price'] as int).toDouble() : json['price'] as double,
      imageUrl: json['image_url'] ?? json['imageUrl'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      category: json['category'] as String,
      traderId: json['trader_id']?.toString() ?? '',
      traderName: json['trader_name'] as String,
      rating: json['rating'] is int ? (json['rating'] as int).toDouble() : json['rating'] as double,
      reviewCount: json['review_count'] as int,
      isAvailable: json['is_available'] ?? json['isAvailable'] ?? true,
      estimatedDuration:
          Duration(minutes: json['estimated_duration'] is int ? json['estimated_duration'] as int : 60),
      features: List<String>.from(json['features'] ?? []),
      pricing: Map<String, dynamic>.from(json['pricing'] ?? {}),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'images': images,
      'category': category,
      'traderId': traderId,
      'traderName': traderName,
      'rating': rating,
      'reviewCount': reviewCount,
      'isAvailable': isAvailable,
      'estimatedDurationMinutes': estimatedDuration.inMinutes,
      'features': features,
      'pricing': pricing,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  Service copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? imageUrl,
    List<String>? images,
    String? category,
    String? traderId,
    String? traderName,
    double? rating,
    int? reviewCount,
    bool? isAvailable,
    Duration? estimatedDuration,
    List<String>? features,
    Map<String, dynamic>? pricing,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Service(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      images: images ?? this.images,
      category: category ?? this.category,
      traderId: traderId ?? this.traderId,
      traderName: traderName ?? this.traderName,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      isAvailable: isAvailable ?? this.isAvailable,
      estimatedDuration: estimatedDuration ?? this.estimatedDuration,
      features: features ?? this.features,
      pricing: pricing ?? this.pricing,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'Service(id: $id, name: $name, price: $price, category: $category)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Service && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

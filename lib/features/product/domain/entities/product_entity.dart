class ProductEntity {
  final int id;
  final String name;
  final String? description;
  final double price;
  final int stockQuantity;
  final String? imageUrl;
  final bool isActive;
  final int categoryId;
  final String categoryName;
  final int userId;
  final String traderName;
  final DateTime createdAt;
  final DateTime updatedAt;
  final double? discountPercentage;
  final double? discountPrice;
  final bool isOnSale;
  final Map<String, dynamic>? specifications;
  final List<String>? images;
  final double rating;
  final int reviewCount;
  final List<String>? compatibleCars; // New field for car compatibility

  const ProductEntity({
    required this.id,
    required this.name,
    this.description,
    required this.price,
    required this.stockQuantity,
    this.imageUrl,
    required this.isActive,
    required this.categoryId,
    required this.categoryName,
    required this.userId,
    required this.traderName,
    required this.createdAt,
    required this.updatedAt,
    this.discountPercentage,
    this.discountPrice,
    this.isOnSale = false,
    this.specifications,
    this.images,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.compatibleCars,
  });

  factory ProductEntity.fromJson(Map<String, dynamic> json) {
    return ProductEntity(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: double.parse(json['price'].toString()),
      stockQuantity: json['stock_quantity'],
      imageUrl: json['image_url'],
      isActive: json['is_active'] ?? true,
      categoryId: json['category_id'],
      categoryName: json['category']['name_en'] ?? json['category']['name'],
      userId: json['user_id'],
      traderName: '${json['user']['first_name']} ${json['user']['last_name']}',
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      discountPercentage: json['discount_percentage'] != null
          ? double.parse(json['discount_percentage'].toString())
          : null,
      discountPrice: json['discount_price'] != null
          ? double.parse(json['discount_price'].toString())
          : null,
      isOnSale: json['is_on_sale'] ?? false,
      specifications: json['specifications'] != null
          ? Map<String, dynamic>.from(json['specifications'])
          : null,
      images: json['images'] != null ? List<String>.from(json['images']) : null,
      rating: json['rating'] != null
          ? double.parse(json['rating'].toString())
          : 0.0,
      reviewCount: json['review_count'] ?? 0,
      compatibleCars: json['compatible_cars'] != null
          ? List<String>.from(json['compatible_cars'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'stock_quantity': stockQuantity,
      'image_url': imageUrl,
      'is_active': isActive,
      'category_id': categoryId,
      'category_name': categoryName,
      'user_id': userId,
      'trader_name': traderName,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'discount_percentage': discountPercentage,
      'discount_price': discountPrice,
      'is_on_sale': isOnSale,
      'specifications': specifications,
      'images': images,
      'rating': rating,
      'review_count': reviewCount,
      'compatible_cars': compatibleCars,
    };
  }

  ProductEntity copyWith({
    int? id,
    String? name,
    String? description,
    double? price,
    int? stockQuantity,
    String? imageUrl,
    bool? isActive,
    int? categoryId,
    String? categoryName,
    int? userId,
    String? traderName,
    DateTime? createdAt,
    DateTime? updatedAt,
    double? discountPercentage,
    double? discountPrice,
    bool? isOnSale,
    Map<String, dynamic>? specifications,
    List<String>? images,
    double? rating,
    int? reviewCount,
    List<String>? compatibleCars,
  }) {
    return ProductEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description,
      price: price ?? this.price,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      imageUrl: imageUrl,
      isActive: isActive ?? this.isActive,
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      userId: userId ?? this.userId,
      traderName: traderName ?? this.traderName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      discountPrice: discountPrice ?? this.discountPrice,
      isOnSale: isOnSale ?? this.isOnSale,
      specifications: specifications ?? this.specifications,
      images: images ?? this.images,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      compatibleCars: compatibleCars ?? this.compatibleCars,
    );
  }

  @override
  String toString() {
    return 'ProductEntity(id: $id, name: $name, price: $price, category: $categoryName)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ProductEntity &&
        other.id == id &&
        other.name == name &&
        other.description == description &&
        other.price == price &&
        other.stockQuantity == stockQuantity &&
        other.imageUrl == imageUrl &&
        other.isActive == isActive &&
        other.categoryId == categoryId &&
        other.categoryName == categoryName &&
        other.userId == userId &&
        other.traderName == traderName;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        description.hashCode ^
        price.hashCode ^
        stockQuantity.hashCode ^
        imageUrl.hashCode ^
        isActive.hashCode ^
        categoryId.hashCode ^
        categoryName.hashCode ^
        userId.hashCode ^
        traderName.hashCode;
  }
}

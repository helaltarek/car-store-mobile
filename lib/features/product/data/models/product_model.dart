import '../../domain/entities/product_entity.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
    required super.id,
    required super.name,
    super.description,
    required super.price,
    required super.stockQuantity,
    super.imageUrl,
    required super.isActive,
    required super.categoryId,
    required super.categoryName,
    required super.userId,
    required super.traderName,
    required super.createdAt,
    required super.updatedAt,
    super.discountPercentage,
    super.discountPrice,
    super.isOnSale,
    super.specifications,
    super.images,
    super.rating,
    super.reviewCount,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: double.parse(json['price'].toString()),
      stockQuantity: json['stock_quantity'],
      imageUrl: json['image_url'],
      isActive: json['is_active'] ?? true,
      categoryId: json['category_id'],
      categoryName: json['category'] != null
          ? json['category']['name_en'] ?? json['category']['name'] ?? ''
          : '',
      userId: json['user_id'],
      traderName: json['user'] != null
          ? '${json['user']['first_name']} ${json['user']['last_name']}'
          : '',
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
    );
  }

  // Factory method to convert from ApiService Product
  factory ProductModel.fromApiProduct(dynamic apiProduct) {
    // Assuming apiProduct is a Map<String, dynamic> from ApiService
    final json = apiProduct is Map<String, dynamic> ? apiProduct : 
                 (apiProduct as Map<String, dynamic>);
    
    return ProductModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'],
      price: (json['price'] ?? 0.0).toDouble(),
      stockQuantity: json['stock_quantity'] ?? 0,
      imageUrl: json['image_url'],
      isActive: json['is_active'] ?? true,
      categoryId: json['category_id'] ?? 0,
      categoryName: json['category_name'] ?? 'Unknown Category',
      userId: json['user_id'] ?? 0,
      traderName: json['trader_name'] ?? 'Unknown Trader',
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : DateTime.now(),
      updatedAt: json['updated_at'] != null 
          ? DateTime.parse(json['updated_at']) 
          : DateTime.now(),
      discountPercentage: json['discount_percentage']?.toDouble(),
      discountPrice: json['discount_price']?.toDouble(),
      isOnSale: json['is_on_sale'] ?? false,
      specifications: json['specifications'] is Map<String, dynamic> 
          ? Map<String, dynamic>.from(json['specifications']) 
          : null,
      images: json['images'] is List 
          ? List<String>.from(json['images']) 
          : null,
      rating: (json['rating'] ?? 0.0).toDouble(),
      reviewCount: json['review_count'] ?? 0,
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
    };
  }

  factory ProductModel.fromEntity(ProductEntity entity) {
    return ProductModel(
      id: entity.id,
      name: entity.name,
      description: entity.description,
      price: entity.price,
      stockQuantity: entity.stockQuantity,
      imageUrl: entity.imageUrl,
      isActive: entity.isActive,
      categoryId: entity.categoryId,
      categoryName: entity.categoryName,
      userId: entity.userId,
      traderName: entity.traderName,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      discountPercentage: entity.discountPercentage,
      discountPrice: entity.discountPrice,
      isOnSale: entity.isOnSale,
      specifications: entity.specifications,
      images: entity.images,
      rating: entity.rating,
      reviewCount: entity.reviewCount,
    );
  }
}

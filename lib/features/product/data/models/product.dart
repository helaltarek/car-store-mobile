class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final List<String> images;
  final String category;
  final String brand;
  final String model;
  final List<String> compatibleModels;
  final double rating;
  final int reviewCount;
  final int stockQuantity;
  final bool isAvailable;
  final String traderId;
  final String traderName;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Map<String, dynamic> specifications;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.images,
    required this.category,
    required this.brand,
    required this.model,
    required this.compatibleModels,
    required this.rating,
    required this.reviewCount,
    required this.stockQuantity,
    required this.isAvailable,
    required this.traderId,
    required this.traderName,
    required this.createdAt,
    required this.updatedAt,
    required this.specifications,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: json['price'] as double,
      imageUrl: json['imageUrl'] as String,
      images: List<String>.from(json['images'] as List),
      category: json['category'] as String,
      brand: json['brand'] as String,
      model: json['model'] as String,
      compatibleModels: List<String>.from(json['compatibleModels'] as List),
      rating: json['rating'] as double,
      reviewCount: json['reviewCount'] as int,
      stockQuantity: json['stockQuantity'] as int,
      isAvailable: json['isAvailable'] as bool,
      traderId: json['traderId'] as String,
      traderName: json['traderName'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      specifications: Map<String, dynamic>.from(json['specifications'] as Map),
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
      'brand': brand,
      'model': model,
      'compatibleModels': compatibleModels,
      'rating': rating,
      'reviewCount': reviewCount,
      'stockQuantity': stockQuantity,
      'isAvailable': isAvailable,
      'traderId': traderId,
      'traderName': traderName,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'specifications': specifications,
    };
  }

  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? imageUrl,
    List<String>? images,
    String? category,
    String? brand,
    String? model,
    List<String>? compatibleModels,
    double? rating,
    int? reviewCount,
    int? stockQuantity,
    bool? isAvailable,
    String? traderId,
    String? traderName,
    DateTime? createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? specifications,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      images: images ?? this.images,
      category: category ?? this.category,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      compatibleModels: compatibleModels ?? this.compatibleModels,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      isAvailable: isAvailable ?? this.isAvailable,
      traderId: traderId ?? this.traderId,
      traderName: traderName ?? this.traderName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      specifications: specifications ?? this.specifications,
    );
  }

  @override
  String toString() {
    return 'Product(id: $id, name: $name, price: $price, category: $category)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Product && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

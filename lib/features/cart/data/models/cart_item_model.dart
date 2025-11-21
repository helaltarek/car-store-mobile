import '../../domain/entities/cart_item_entity.dart';
import '../../../product/data/models/product_model.dart';

class CartItemModel extends CartItemEntity {
  CartItemModel({
    required super.id,
    required super.product,
    required super.quantity,
    super.specifications,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'] as int,
      product: ProductModel.fromJson(json['product'] as Map<String, dynamic>),
      quantity: json['quantity'] as int,
      specifications: json['specifications'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'product': product.toJson(),
      'quantity': quantity,
      'specifications': specifications,
    };
  }

  CartItemModel copyWith({
    int? id,
    ProductModel? product,
    int? quantity,
    Map<String, dynamic>? specifications,
  }) {
    return CartItemModel(
      id: id ?? this.id,
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      specifications: specifications ?? this.specifications,
    );
  }
}

import '../../../product/data/models/product_model.dart';

class CartItemEntity {
  final int id;
  final ProductModel product;
  final int quantity;
  final Map<String, dynamic>? specifications;

  CartItemEntity({
    required this.id,
    required this.product,
    required this.quantity,
    this.specifications,
  });

  double get totalPrice => product.price * quantity;

  CartItemEntity copyWith({
    int? id,
    ProductModel? product,
    int? quantity,
    Map<String, dynamic>? specifications,
  }) {
    return CartItemEntity(
      id: id ?? this.id,
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      specifications: specifications ?? this.specifications,
    );
  }
}

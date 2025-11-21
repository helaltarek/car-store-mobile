import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/cart_item_entity.dart';

abstract class CartRepository {
  // Get all cart items for the current user
  Future<Either<Failure, List<CartItemEntity>>> getCartItems();

  // Add item to cart
  Future<Either<Failure, CartItemEntity>> addToCart({
    required int productId,
    required int quantity,
  });

  // Update cart item quantity
  Future<Either<Failure, CartItemEntity>> updateCartItem({
    required int cartItemId,
    required int quantity,
  });

  // Remove item from cart
  Future<Either<Failure, bool>> removeFromCart(int cartItemId);

  // Clear entire cart
  Future<Either<Failure, bool>> clearCart();

  // Get cart total
  Future<Either<Failure, double>> getCartTotal();
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:badges/badges.dart' as badges;
import '../provider/cart_provider.dart';
import '../../../../utils/constants.dart';
import '../../../../routes/routes.dart';

class CartIcon extends StatelessWidget {
  final Color? iconColor;
  final double iconSize;

  const CartIcon({
    super.key,
    this.iconColor,
    this.iconSize = 24,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cartProvider, child) {
        final itemCount = cartProvider.itemCount;

        return IconButton(
          onPressed: () {
            Navigator.of(context).pushNamed(Routes.cart);
          },
          icon: badges.Badge(
            badgeContent: itemCount > 0
                ? Text(
                    itemCount.toString(),
                    style: const TextStyle(
                      color: AppColors.textLight,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  )
                : null,
            badgeStyle: badges.BadgeStyle(
              badgeColor: AppColors.accentRed,
              padding: const EdgeInsets.all(4),
            ),
            position: badges.BadgePosition.topEnd(top: -8, end: -8),
            child: Icon(
              Icons.shopping_cart,
              color: iconColor ?? AppColors.textPrimary,
              size: iconSize,
            ),
          ),
        );
      },
    );
  }
}

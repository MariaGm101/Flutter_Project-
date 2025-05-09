import 'package:flutter/material.dart';
import 'package:flutter_furniture_app/services/cart_service.dart';
import 'package:provider/provider.dart';

class CartBadgeAlternative extends StatelessWidget {
  final Widget child;
  final Color badgeColor;
  final VoidCallback? onTap;

  const CartBadgeAlternative({
    super.key,
    required this.child,
    this.badgeColor = const Color(0xFF4A6741),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<CartService>(
      builder: (context, cart, _) {
        return Stack(
          children: [
            GestureDetector(
              onTap: onTap,
              child: child,
            ),
            if (cart.itemCount > 0)
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: badgeColor,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${cart.itemCount}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

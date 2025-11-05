import 'package:flutter/material.dart';
import 'package:flower_shop/models/flower.dart';
import 'package:flower_shop/screens/flower_details_screen.dart';
import 'package:provider/provider.dart';
import 'package:flower_shop/providers/favorites_provider.dart';
import 'package:flower_shop/providers/cart_provider.dart';

class FlowerItem extends StatelessWidget {
  final Flower flower;

  const FlowerItem({
    Key? key,
    required this.flower,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // استخدام context.select للاستماع فقط لتغيير حالة المفضلة للزهرة الحالية
    // هذا يمنع إعادة بناء العنصر عند تغيير أي زهرة أخرى في المفضلة
    final isFavorite = context.select<FavoritesProvider, bool>(
        (provider) => provider.isFavorite(flower.id));

    // نستخدم read للحصول على المزود بدون الاستماع للتغييرات
    // لأننا سنستخدمه فقط لاستدعاء الدوال
    final favoritesProvider = context.read<FavoritesProvider>();
    final cartProvider = context.read<CartProvider>();

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FlowerDetailsScreen(flower: flower),
          ),
        );
      },
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  // صورة الزهرة
                  ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(12)),
                    child: _buildFlowerImage(),
                  ),

                  // زر المفضلة
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.8),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite ? Colors.red : Colors.grey,
                          size: 20,
                        ),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 30,
                          minHeight: 30,
                        ),
                        onPressed: () {
                          if (isFavorite) {
                            favoritesProvider.removeFromFavorites(flower.id);
                          } else {
                            favoritesProvider.addToFavorites(flower);
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    flower.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${flower.price.toStringAsFixed(2)} ريال',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.green[700],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          cartProvider.addToCart(flower);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content:
                                  Text('تمت إضافة ${flower.name} إلى السلة'),
                              backgroundColor: Colors.green,
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.pink[50],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.add_shopping_cart,
                            color: Colors.pink[700],
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFlowerImage() {
    // إذا كانت الصورة محلية
    if (flower.isLocal) {
      return Image.asset(
        flower.imageUrl,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (context, error, stackTrace) {
          print('خطأ في تحميل الصورة المحلية: $error');
          return _buildErrorWidget();
        },
      );
    }
    // إذا كانت الصورة من الإنترنت
    else {
      return Image.network(
        flower.imageUrl,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                  : null,
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          print('خطأ في تحميل الصورة من الإنترنت: $error');
          return _buildErrorWidget();
        },
      );
    }
  }

  Widget _buildErrorWidget() {
    return Container(
      color: Colors.grey[200],
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(
              Icons.error_outline,
              color: Colors.red,
              size: 30,
            ),
            SizedBox(height: 8),
            Text(
              'تعذر تحميل الصورة',
              style: TextStyle(color: Colors.red),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ImageHelper {
  static Future<bool> assetExists(String assetPath) async {
    try {
      final ByteData data = await rootBundle.load(assetPath);
      return data.lengthInBytes > 0;
    } catch (e) {
      return false;
    }
  }

  static String getFallbackImageForCategory(String category) {
    switch (category.toLowerCase()) {
      case 'chair':
        return 'assets/images/chairs/default_chair.jpg';
      case 'sofa':
        return 'assets/images/sofas/default_sofa.jpg';
      case 'table':
        return 'assets/images/tables/default_table.jpg';
      case 'lamp':
        return 'assets/images/lamps/default_lamp.jpg';
      case 'decor':
        return 'assets/images/decor/default_decor.jpg';
      default:
        return 'assets/images/default_furniture.jpg';
    }
  }

  static Widget displayImage({
    required String imagePath,
    required String category,
    BoxFit fit = BoxFit.cover,
    double? width,
    double? height,
  }) {
    return FutureBuilder<bool>(
      future: assetExists(imagePath),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Container(
            width: width,
            height: height,
            color: Colors.grey[200],
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasData && snapshot.data == true) {
          return Image.asset(
            imagePath,
            fit: fit,
            width: width,
            height: height,
            errorBuilder: (context, error, stackTrace) {
              return _buildErrorWidget(category, width, height);
            },
          );
        } else {
          return Image.asset(
            getFallbackImageForCategory(category),
            fit: fit,
            width: width,
            height: height,
            errorBuilder: (context, error, stackTrace) {
              return _buildErrorWidget(category, width, height);
            },
          );
        }
      },
    );
  }

  static Widget _buildErrorWidget(
      String category, double? width, double? height) {
    return Container(
      width: width,
      height: height,
      color: Colors.grey[200],
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _getCategoryIcon(category),
              size: 40,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 8),
            Text(
              'Image not available',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  static IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'chair':
        return Icons.chair_outlined;
      case 'sofa':
        return Icons.weekend_outlined;
      case 'table':
        return Icons.table_bar_outlined;
      case 'lamp':
        return Icons.light_outlined;
      case 'decor':
        return Icons.home_outlined;
      default:
        return Icons.category_outlined;
    }
  }
}

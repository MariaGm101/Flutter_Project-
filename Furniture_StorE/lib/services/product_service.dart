import 'package:flutter_furniture_app/models/product.dart';

class ProductService {
  final List<Product> _products = [
    Product(
      id: 1,
      name: 'Oscillating Fans',
      description:
          'The user-friendly front operation panel and remote control system.',
      price: 26.00,
      imageAsset: 'assets/images/decor/2.jpeg',
      category: 'Decor',
    ),
    Product(
      id: 2,
      name: 'Chrome Lamp',
      description:
          'Perfect for bedside, livingroom, office, kids room or college dorm.',
      price: 18.99,
      imageAsset: 'assets/images/lamps/l4.jpeg',
      category: 'Lamp',
    ),
    Product(
      id: 3,
      name: 'Alarm Clock',
      description: 'Modern design with wooden base and analog display.',
      price: 15.50,
      imageAsset: 'assets/images/decor/3.jpeg',
      category: 'Decor',
    ),
    Product(
      id: 4,
      name: 'Wooden Chair',
      description: 'Comfortable wooden chair with ergonomic design.',
      price: 45.99,
      imageAsset: 'assets/images/chairs/c2.jpg',
      category: 'Chair',
    ),
    Product(
      id: 5,
      name: 'Dining Chair',
      description: 'Elegant dining chair with cushioned seat.',
      price: 39.99,
      imageAsset: 'assets/images/chairs/c1.jpg',
      category: 'Chair',
    ),
    Product(
      id: 6,
      name: 'Office Chair',
      description: 'Ergonomic office chair with adjustable height.',
      price: 89.99,
      imageAsset: 'assets/images/chairs/c3.jpg',
      category: 'Chair',
    ),
    Product(
      id: 7,
      name: 'Coffee Table',
      description: 'Modern coffee table with storage compartment.',
      price: 89.99,
      imageAsset: 'assets/images/tables/t3.jpeg',
      category: 'Table',
    ),
    Product(
      id: 8,
      name: 'Dining Table',
      description: 'Elegant wooden dining table for 6 people.',
      price: 199.99,
      imageAsset: 'assets/images/tables/t1.jpeg',
      category: 'Table',
    ),
    Product(
      id: 9,
      name: 'Modern Sofa',
      description: 'Comfortable modern sofa with premium fabric.',
      price: 599.99,
      imageAsset: 'assets/images/sofas/s2.jpg',
      category: 'Sofa',
    ),
    Product(
      id: 10,
      name: 'Sectional Sofa',
      description: 'L-shaped sectional sofa with chaise lounge.',
      price: 799.99,
      imageAsset: 'assets/images/sofas/s1.jpg',
      category: 'Sofa',
    ),
    Product(
      id: 11,
      name: 'Office Lamp',
      description: 'Modern floor lamp with adjustable brightness.',
      price: 49.99,
      imageAsset: 'assets/images/lamps/l2.jpeg',
      category: 'Lamp',
    ),
    Product(
      id: 12,
      name: 'Wall Decor',
      description: 'Elegant wall art for living room or bedroom.',
      price: 29.99,
      imageAsset: 'assets/images/decor/walldecor.jpg',
      category: 'Decor',
    ),
  ];

  Future<List<Product>> getProducts() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return _products;
  }

  Future<List<Product>> getProductsByCategory(String category) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return _products.where((product) => product.category == category).toList();
  }

  Future<List<Product>> searchProducts(String query) async {
    await Future.delayed(const Duration(milliseconds: 800));

    final lowercaseQuery = query.toLowerCase();
    return _products.where((product) {
      return product.name.toLowerCase().contains(lowercaseQuery) ||
          product.description.toLowerCase().contains(lowercaseQuery) ||
          product.category.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }

  Future<Product?> getProductById(int id) async {
    await Future.delayed(const Duration(milliseconds: 500));

    try {
      return _products.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }
}

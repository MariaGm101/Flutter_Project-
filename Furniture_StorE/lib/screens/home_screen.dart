import 'package:flutter/material.dart';
import 'package:flutter_furniture_app/models/product.dart';
import 'package:flutter_furniture_app/screens/cart/cart_screen.dart';
import 'package:flutter_furniture_app/screens/category_screen.dart';
import 'package:flutter_furniture_app/screens/search_screen.dart';
import 'package:flutter_furniture_app/services/cart_service.dart';
import 'package:flutter_furniture_app/services/product_service.dart';
import 'package:flutter_furniture_app/widgets/category_item.dart';
import 'package:flutter_furniture_app/widgets/product_card.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ProductService _productService = ProductService();
  final List<String> _categories = [
    'All Product',
    'Chair',
    'Sofa',
    'Table',
    'Lamp',
    'Decor'
  ];

  final List<String> _categoryImages = [
    'assets/images/categories/all.png',
    'assets/images/categories/chair.png',
    'assets/images/categories/sofa.png',
    'assets/images/categories/table.png',
    'assets/images/categories/lamp.png',
    'assets/images/categories/decor.png',
  ];

  int _selectedCategoryIndex = 0;
  int _selectedNavIndex = 2;
  List<Product> _products = [];
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final products = await _productService.getProducts();
      setState(() {
        _products = products;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _hasError = true;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading products: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _navigateToCategory(int index) {
    if (index == 0) {
      // All Products - stay on home screen
      setState(() {
        _selectedCategoryIndex = index;
      });
      return;
    }

    final category = _categories[index];
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CategoryScreen(
          category: category,
          imageAsset: _categoryImages[index],
        ),
      ),
    ).then((_) {
      // When returning to home screen, refresh products
      _loadProducts();
    });
  }

  void _navigateToSearch() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SearchScreen(),
      ),
    );
  }

  void _navigateToCart() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CartScreen(),
      ),
    );
  }

  void _addToCart(Product product) {
    try {
      context.read<CartService>().addItem(product);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${product.name} added to cart'),
          backgroundColor: const Color(0xFF4A6741),
          action: SnackBarAction(
            label: 'VIEW CART',
            textColor: Colors.white,
            onPressed: _navigateToCart,
          ),
        ),
      );
    } catch (e) {
      print('Error adding product to cart: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error adding product to cart: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cartService = context.watch<CartService>();

    // Filter products if a category is selected
    final displayedProducts = _selectedCategoryIndex == 0
        ? _products
        : _products
            .where((p) => p.category == _categories[_selectedCategoryIndex])
            .toList();

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.menu, color: Color(0xFF333333)),
                    onPressed: () {},
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: _navigateToSearch,
                    child: Container(
                      height: 40,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF8FB98A),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.search, color: Colors.white),
                          const SizedBox(width: 8),
                          Text(
                            'Search product',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Stack(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.shopping_cart_outlined,
                            color: Color(0xFF333333)),
                        onPressed: _navigateToCart,
                      ),
                      if (cartService.itemCount > 0)
                        Positioned(
                          right: 8,
                          top: 8,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Color(0xFF4A6741),
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${cartService.itemCount}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),

            // Title
            const Padding(
              padding: EdgeInsets.fromLTRB(24, 16, 24, 4),
              child: Text(
                'Interior in Unique Style',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                  height: 1.2,
                ),
              ),
            ),

            // Subtitle
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
              child: Text(
                'Make home for better living',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ),

            // Categories
            SizedBox(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  return CategoryItem(
                    imageAsset: _categoryImages[index],
                    title: _categories[index],
                    isSelected: _selectedCategoryIndex == index,
                    onTap: () => _navigateToCategory(index),
                  );
                },
              ),
            ),

            // Products
            Expanded(
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                      valueColor:
                          AlwaysStoppedAnimation<Color>(Color(0xFF4A6741)),
                    ))
                  : _hasError
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.error_outline,
                                size: 60,
                                color: Colors.red[300],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Error loading products',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(height: 8),
                              ElevatedButton(
                                onPressed: _loadProducts,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF4A6741),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 8),
                                ),
                                child: const Text('Try Again'),
                              ),
                            ],
                          ),
                        )
                      : displayedProducts.isEmpty
                          ? Center(
                              child: Text(
                                'No products found',
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                            )
                          : ListView.builder(
                              padding: const EdgeInsets.all(16),
                              itemCount: displayedProducts.length,
                              itemBuilder: (context, index) {
                                final product = displayedProducts[index];
                                return ProductCard(
                                  product: product,
                                  onAddToCart: () => _addToCart(product),
                                );
                              },
                            ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 70,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF4A6741).withOpacity(0.9),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(0, Icons.grid_view_rounded),
            _buildNavItem(1, Icons.search, onTap: _navigateToSearch),
            _buildCenterNavItem(),
            _buildNavItem(3, Icons.favorite_border),
            Stack(
              children: [
                _buildNavItem(4, Icons.shopping_cart_outlined,
                    onTap: _navigateToCart),
                if (cartService.itemCount > 0)
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${cartService.itemCount}',
                        style: const TextStyle(
                          color: Color(0xFF4A6741),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, {VoidCallback? onTap}) {
    final isSelected = _selectedNavIndex == index;
    return IconButton(
      icon: Icon(
        icon,
        color: isSelected ? Colors.white : Colors.white.withOpacity(0.7),
        size: 24,
      ),
      onPressed: onTap ??
          () {
            setState(() {
              _selectedNavIndex = index;
            });
          },
    );
  }

  Widget _buildCenterNavItem() {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
            spreadRadius: 1,
          ),
        ],
      ),
      child: IconButton(
        icon: const Icon(
          Icons.shopping_bag_outlined,
          color: Color(0xFF4A6741),
        ),
        onPressed: _navigateToCart,
      ),
    );
  }
}

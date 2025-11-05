import 'package:flutter/material.dart';
import 'package:flower_shop/models/flower.dart';
import 'package:flower_shop/models/cart_item.dart';

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];
  final double _deliveryFee = 15.0;

  List<CartItem> get items => [..._items];
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  double get subtotal => _items.fold(0, (sum, item) => sum + item.total);
  double get deliveryFee =>
      subtotal > 200 ? 0 : _deliveryFee; // توصيل مجاني للطلبات فوق 200 ريال
  double get total => subtotal + deliveryFee;

  void addToCart(Flower flower) {
    final existingIndex =
        _items.indexWhere((item) => item.flower.id == flower.id);

    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(flower: flower));
    }

    notifyListeners();
  }

  void removeFromCart(int flowerId) {
    _items.removeWhere((item) => item.flower.id == flowerId);
    notifyListeners();
  }

  void increaseQuantity(int flowerId) {
    final existingIndex =
        _items.indexWhere((item) => item.flower.id == flowerId);

    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
      notifyListeners();
    }
  }

  void decreaseQuantity(int flowerId) {
    final existingIndex =
        _items.indexWhere((item) => item.flower.id == flowerId);

    if (existingIndex >= 0) {
      if (_items[existingIndex].quantity > 1) {
        _items[existingIndex].quantity--;
      } else {
        _items.removeAt(existingIndex);
      }

      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}

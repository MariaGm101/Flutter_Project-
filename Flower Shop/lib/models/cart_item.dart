import 'package:flower_shop/models/flower.dart';

class CartItem {
  final Flower flower;
  int quantity;

  CartItem({
    required this.flower,
    this.quantity = 1,
  });

  double get total => flower.price * quantity;
}

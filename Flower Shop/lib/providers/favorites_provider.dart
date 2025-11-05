import 'package:flutter/material.dart';
import 'package:flower_shop/models/flower.dart';

class FavoritesProvider with ChangeNotifier {
  final List<Flower> _favorites = [];

  List<Flower> get favorites => [..._favorites];

  bool isFavorite(int flowerId) {
    return _favorites.any((flower) => flower.id == flowerId);
  }

  void addToFavorites(Flower flower) {
    if (!isFavorite(flower.id)) {
      _favorites.add(flower);
      notifyListeners();
    }
  }

  void removeFromFavorites(int flowerId) {
    _favorites.removeWhere((flower) => flower.id == flowerId);
    notifyListeners();
  }

  void toggleFavorite(Flower flower) {
    if (isFavorite(flower.id)) {
      removeFromFavorites(flower.id);
    } else {
      addToFavorites(flower);
    }
  }
}

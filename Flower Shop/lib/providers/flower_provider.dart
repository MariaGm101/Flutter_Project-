import 'package:flutter/material.dart';
import 'package:flower_shop/models/flower.dart';
import 'package:flower_shop/services/flower_service.dart';

class FlowerProvider with ChangeNotifier {
  final FlowerService _flowerService = FlowerService();
  List<Flower> _flowers = [];
  bool _isLoading = false;
  String _error = '';
  //

  List<Flower> get flowers => _flowers;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> fetchFlowers() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      // أولاً نحاول تحميل الزهور من API
      final apiFlowers = await _flowerService.getFlowersFromApi();
      _flowers = apiFlowers;
    } catch (e) {
      print('خطأ في تحميل الزهور من API: $e');
      // في حالة فشل API، نستخدم الزهور المحلية
      _flowers = _flowerService.getLocalFlowers();
      _error = 'تعذر تحميل الزهور من الخادم، تم استخدام البيانات المحلية';
    }

    _isLoading = false;
    notifyListeners();
  }
}

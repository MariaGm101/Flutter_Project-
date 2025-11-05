import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flower_shop/models/flower.dart';

class FlowerService {
  final String apiUrl =
      'https://your-api-url.com/flowers'; 
  Future<List<Flower>> getFlowersFromApi() async {
    try {
      final response = await http.get(Uri.parse(apiUrl)).timeout(
            const Duration(seconds: 10),
          );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Flower.fromJson(json)).toList();
      } else {
        throw Exception('فشل في تحميل الزهور: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('خطأ في الاتصال: $e');
    }
  }

  // الزهور المحلية كبديل في حالة فشل API
  List<Flower> getLocalFlowers() {
    return [
      Flower(
        id: 1,
        name: 'وردة حمراء',
        description: 'وردة حمراء جميلة',
        price: 50.0,
        imageUrl: 'assets/images/red_roses.jpg',
        isLocal: true,
      ),
      Flower(
        id: 2,
        name: 'زنبق أبيض',
        description: 'زنبق أبيض رائع',
        price: 45.0,
        imageUrl: 'assets/images/white_lilies.jpg',
        isLocal: true,
      ),
      Flower(
        id: 3,
        name: 'توليب أصفر',
        description: 'توليب أصفر مشرق',
        price: 35.0,
        imageUrl: 'assets/images/summer_flowers.jpg',
        isLocal: true,
      ),
      Flower(
        id: 4,
        name: 'أوركيد',
        description: 'زهرة أوركيد فاخرة',
        price: 80.0,
        imageUrl: 'assets/images/tropical_mix.jpg',
        isLocal: true,
      ),
    ];
  }
}

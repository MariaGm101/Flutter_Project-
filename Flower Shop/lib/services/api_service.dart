import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/flower.dart';

class ApiService {
  // Replace with your actual API endpoint
  final String baseUrl = 'https://your-api-endpoint.com/api';

  Future<List<Flower>> getFlowers() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/flowers'));

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => Flower.fromJson(json)).toList();
      } else {
        throw Exception('فشل في تحميل الزهور من الخادم');
      }
    } catch (e) {
      // If API fails, throw to use mock data
      throw Exception('خطأ في الاتصال بالخادم: $e');
    }
  }

  Future<Flower> getFlowerById(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/flowers/$id'));

      if (response.statusCode == 200) {
        return Flower.fromJson(json.decode(response.body));
      } else {
        throw Exception('فشل في تحميل تفاصيل الزهرة');
      }
    } catch (e) {
      throw Exception('خطأ في الاتصال بالخادم: $e');
    }
  }
}

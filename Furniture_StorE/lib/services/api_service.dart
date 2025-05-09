import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_furniture_app/models/furniture.dart';

class ApiService {
  static const String baseUrl =
      'https://api.bigcommerce.com/stores/qxxcs5pzkv/v3/catalog/products';
  static const String accessToken = 'o7s0upgclzv6wv3mrkj08ykmoi42z70';

  static Future<List<dynamic>> fetchProducts() async {
    try {
      final response = await http.get(
        Uri.parse(baseUrl),
        headers: {
          'X-Auth-Token': accessToken,
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['data'];
      } else {
        print('API Error: \${response.statusCode}');
        print('Response body: \${response.body}');
        return getMockFurniture();
      }
    } catch (e) {
      print('Exception occurred: \$e');
      return getMockFurniture();
    }
  }

  static List<Furniture> getMockFurniture() {
    return [
      Furniture(
        id: 1,
        name: 'Modern Sofa',
        description: 'A comfortable modern sofa with premium fabric.',
        price: 599.99,
        imageAsset: 'assets/images/sofas/sofa1.jpg',
        category: 'Sofa',
      ),
      Furniture(
        id: 2,
        name: 'Wooden Dining Table',
        description: 'Elegant wooden dining table for 6 people.',
        price: 349.99,
        imageAsset: 'assets/images/tables/table2.jpg',
        category: 'Table',
      ),
      Furniture(
        id: 3,
        name: 'Office Chair',
        description: 'Ergonomic office chair with lumbar support.',
        price: 199.99,
        imageAsset: 'assets/images/chairs/chair3.jpg',
        category: 'Chair',
      ),
    ];
  }

  Future<List<Furniture>> fetchFurniture() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/furniture'))
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Furniture.fromMap(json)).toList();
      } else {
        print('API returned status code: ${response.statusCode}');
        return getMockFurniture();
      }
    } catch (e) {
      print('Error fetching furniture: $e');
      return getMockFurniture();
    }
  }

  Future<List<Furniture>> fetchFurnitureByCategory(String category) async {
    try {
      final response = await http
          .get(
            Uri.parse('$baseUrl/furniture?category=$category'),
          )
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Furniture.fromMap(json)).toList();
      } else {
        print('API returned status code: ${response.statusCode}');
        return getMockFurniture()
            .where((item) => category == 'All' || item.category == category)
            .toList();
      }
    } catch (e) {
      print('Error fetching furniture by category: $e');
      return getMockFurniture()
          .where((item) => category == 'All' || item.category == category)
          .toList();
    }
  }

  Future<Furniture> getFurnitureDetails(int id) async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/furniture/$id'))
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final dynamic data = json.decode(response.body);
        return Furniture.fromMap(data);
      } else {
        print('API returned status code: ${response.statusCode}');
        return getMockFurniture().firstWhere(
          (item) => item.id == id,
          orElse: () => getMockFurniture().first,
        );
      }
    } catch (e) {
      print('Error fetching furniture details: $e');
      return getMockFurniture().firstWhere(
        (item) => item.id == id,
        orElse: () => getMockFurniture().first,
      );
    }
  }
}

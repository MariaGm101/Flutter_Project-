import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> categories = [
      {
        'name': 'ورود حمراء',
        'image': 'assets/images/red_roses.jpg',
        'count': 15,
      },
      {
        'name': 'ورود بيضاء',
        'image': 'assets/images/white_lilies.jpg',
        'count': 12,
      },
      {
        'name': 'باقات مناسبات',
        'image': 'assets/images/joy_bouquet.jpg',
        'count': 20,
      },
      {
        'name': 'هدايا',
        'image': 'assets/images/tropical_mix.jpg',
        'count': 18,
      },
      {
        'name': 'نباتات داخلية',
        'image': 'assets/images/lavender.jpg',
        'count': 25,
      },
      {
        'name': 'نباتات خارجية',
        'image': 'assets/images/outdoor_plants.jpg',
        'count': 22,
      },
      {
        'name': 'زهور موسمية',
        'image': 'assets/images/spring_flowers.jpg',
        'count': 30,
      },
      {
        'name': 'باقات أعراس',
        'image': 'assets/images/wedding_bouquets.jpg',
        'count': 15,
      },
    ];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.85,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return _buildCategoryCard(context, categories[index]);
        },
      ),
    );
  }

  Widget _buildCategoryCard(
      BuildContext context, Map<String, dynamic> category) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {
          // الانتقال إلى صفحة الفئة
          print('تم النقر على فئة: ${category['name']}');
        },
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.asset(
                  category['image'],
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: const Icon(Icons.image_not_supported,
                          color: Colors.grey),
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category['name'],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${category['count']} منتج',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

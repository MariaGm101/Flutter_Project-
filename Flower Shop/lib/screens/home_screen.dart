import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flower_shop/providers/flower_provider.dart';
import 'package:flower_shop/widgets/flower_grid.dart';
import 'package:flower_shop/widgets/banner_slider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // استخدام read لأننا نحتاج فقط استدعاء الدالة مرة واحدة وليس الاستماع للتغييرات
    Future.microtask(() => context.read<FlowerProvider>().fetchFlowers());
  }

  @override
  Widget build(BuildContext context) {
    // استخدام context.watch لمراقبة التغييرات في FlowerProvider
    // هذا سيعيد بناء الشاشة بالكامل عند تغير أي شيء في FlowerProvider
    final flowerProvider = context.watch<FlowerProvider>();

    if (flowerProvider.isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (flowerProvider.error.isNotEmpty) {
      // نعرض رسالة الخطأ ولكن نستمر في عرض الزهور المحلية
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(flowerProvider.error),
            backgroundColor: Colors.orange,
          ),
        );
      });
    }

    if (flowerProvider.flowers.isEmpty) {
      return const Center(
        child: Text('لا توجد زهور متاحة حالياً'),
      );
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // شريط العروض
          const BannerSlider(),

          // عنوان قسم الزهور المميزة
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Text(
                  'الزهور المميزة',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink[700],
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    // الانتقال إلى صفحة كل الزهور
                  },
                  child: const Text('عرض الكل'),
                ),
              ],
            ),
          ),

          // شبكة الزهور - نستخدم Consumer هنا بدلاً من إعادة بناء الشاشة بالكامل
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: FlowerGrid(flowers: flowerProvider.flowers),
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flower_shop/models/flower.dart';
import 'package:flower_shop/widgets/flower_item.dart';

class FlowerGrid extends StatelessWidget {
  final List<Flower> flowers;

  const FlowerGrid({
    Key? key,
    required this.flowers,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: flowers.length,
      itemBuilder: (context, index) {
        return FlowerItem(flower: flowers[index]);
      },
    );
  }
}

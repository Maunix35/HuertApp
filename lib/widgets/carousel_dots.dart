import 'package:flutter/material.dart';

class CarouselDots extends StatelessWidget {
  final int itemCount;
  final int currentPage;
  final Color activeColor;

  const CarouselDots({
    super.key,
    required this.itemCount,
    required this.currentPage,
    required this.activeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(itemCount, (index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: currentPage == index ? 20 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: currentPage == index
                ? activeColor
                : activeColor.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}
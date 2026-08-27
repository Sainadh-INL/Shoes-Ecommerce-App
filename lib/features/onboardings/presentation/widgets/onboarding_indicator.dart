import 'package:flutter/material.dart';

class PageIndicator extends StatelessWidget {
  final int length;
  final int currentIndex;

  const PageIndicator({
    super.key,
    required this.length,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        length,
            (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.only(right: 6),
          height: 6,
          width: currentIndex == index ? 20 : 6,
          decoration: BoxDecoration(
            color: currentIndex == index
                ? const Color(0xFF3E7BFA)
                : const Color(0xFF3E7BFA).withOpacity(0.25),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
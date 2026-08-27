import 'package:flutter/material.dart';

class AccentDot extends StatelessWidget {
  final double size;
  const AccentDot({super.key, this.size = 10});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: Color(0xFF3E7BFA),
        shape: BoxShape.circle,
      ),
    );
  }
}
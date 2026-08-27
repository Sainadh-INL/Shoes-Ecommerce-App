/* import 'package:flutter/material.dart';

class WaveBottomNavClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    final double notchRadius = 34; // FAB circle radius + small margin
    final double centerX = size.width / 2;

    path.lineTo(centerX - notchRadius - 18, 0);

    path.quadraticBezierTo(
      centerX - notchRadius, 0,
      centerX - notchRadius, 14,
    );

    path.arcToPoint(
      Offset(centerX + notchRadius, 14),
      radius: Radius.circular(notchRadius.toDouble()),
      clockwise: false,
    );

    path.quadraticBezierTo(
      centerX + notchRadius, 0,
      centerX + notchRadius + 18, 0,
    );

    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

 */
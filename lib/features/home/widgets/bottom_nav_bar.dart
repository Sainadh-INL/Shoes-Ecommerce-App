import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 106,
      child: Stack(
        alignment: Alignment.topCenter,
        clipBehavior: Clip.none,
        children: [
          // SVG wave shape as the bar background
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SvgPicture.asset(
              'assets/icons/bottom_bar.svg', // your wave-shaped SVG
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.fitWidth,
            ),
          ),

          // icons row, positioned over the SVG using padding to skip the notch
          Positioned(
            bottom: 46,
            left: 28,
            right: 28,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _navIcon('assets/icons/home.svg', 0),
                _navIcon('assets/icons/heart.svg', 1),
                const SizedBox(width: 56),
                _navIcon('assets/icons/notification.svg', 3),
                _navIcon('assets/icons/user.svg', 4),
              ],
            ),
          ),

          // floating cart button
          Positioned(
            bottom: 60,
            child: GestureDetector(
              onTap: () => onTap(2),
              child: Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Color(0xFF5B9EE1),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFF5B9EE1),
                      blurRadius: 24,
                      spreadRadius: 0,
                      offset: Offset(0, 8),
                    ),
                  ]
                ),
                child: SvgPicture.asset(
                  'assets/icons/bag.svg',
                  width: 24,
                  height: 24,
                  colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _navIcon(String path, int index) {
    final bool selected = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      child: SvgPicture.asset(
        path,
        width: 24,
        height: 24,
        colorFilter: ColorFilter.mode(
          selected ? const Color(0xFF3E7BFA) : Colors.grey.shade400,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}
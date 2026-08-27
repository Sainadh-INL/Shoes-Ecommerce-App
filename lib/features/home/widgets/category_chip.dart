import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CategoryChip extends StatelessWidget {
  final String icon;
  final String name;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryChip({
    super.key,
    required this.icon,
    required this.name,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedSize(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        child: Container(
          height: 44,
          padding: EdgeInsets.symmetric(horizontal: isSelected ? 16 : 12),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF5B9EE1) : Colors.white,
            borderRadius: BorderRadius.circular(22),
          ),
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 32,
                width: 32,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  icon,
                  width: 25,
                  height: 13,
                  colorFilter: ColorFilter.mode(
                    isSelected ? Color(0xFF1A2530) : Color(0xFF1A2530),
                    BlendMode.srcIn,
                  ),
                ),
              ),
              if (isSelected) ...[
                const SizedBox(width: 8),
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
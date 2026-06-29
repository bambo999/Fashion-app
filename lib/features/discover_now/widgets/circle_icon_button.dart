import 'package:flutter/material.dart';
import 'package:lumiere_fashion_app/core/theme/app_colors.dart';

class CircleIconButton extends StatelessWidget {
  final Widget icon;
  final VoidCallback onTap;

  const CircleIconButton({
    super.key,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.creamDark,
        ),
        child: Center(
          child: icon,
        ),
      ),
    );
  }
}

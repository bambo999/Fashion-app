import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class HomePainter extends CustomPainter {
  final bool isSelected;
  HomePainter({required this.isSelected});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = isSelected ? AppColors.black : AppColors.black45
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    path.moveTo(size.width * 0.15, size.height * 0.85);
    path.lineTo(size.width * 0.15, size.height * 0.45);
    path.lineTo(size.width * 0.5, size.height * 0.15);
    path.lineTo(size.width * 0.85, size.height * 0.45);
    path.lineTo(size.width * 0.85, size.height * 0.85);
    path.close();
    canvas.drawPath(path, paint);

    final dotPaint = Paint()
      ..color = isSelected ? AppColors.black : AppColors.black45
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(size.width * 0.5, size.height * 0.62), 2.2, dotPaint);
  }

  @override
  bool shouldRepaint(covariant HomePainter oldDelegate) => oldDelegate.isSelected != isSelected;
}

class CustomHomeIcon extends StatelessWidget {
  final bool isSelected;
  const CustomHomeIcon({super.key, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(22, 22),
      painter: HomePainter(isSelected: isSelected),
    );
  }
}

class CustomHeartIcon extends StatelessWidget {
  final bool isSelected;
  const CustomHeartIcon({super.key, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Icon(
      isSelected ? Icons.favorite : Icons.favorite_border,
      color: isSelected ? AppColors.black : AppColors.black45,
      size: 24,
    );
  }
}

class CustomSettingsIcon extends StatelessWidget {
  final bool isSelected;
  const CustomSettingsIcon({super.key, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Icon(
      isSelected ? Icons.settings : Icons.settings_outlined,
      color: isSelected ? AppColors.black : AppColors.black45,
      size: 24,
    );
  }
}

class CustomProfileIcon extends StatelessWidget {
  final bool isSelected;
  const CustomProfileIcon({super.key, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Icon(
      isSelected ? Icons.person : Icons.person_outline,
      color: isSelected ? AppColors.black : AppColors.black45,
      size: 24,
    );
  }
}

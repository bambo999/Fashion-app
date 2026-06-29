import 'package:flutter/material.dart';
import 'package:lumiere_fashion_app/core/theme/app_colors.dart';

class CreamHeader extends StatelessWidget {
  final Widget child;
  final double paddingBottom;

  const CreamHeader({
    super.key,
    required this.child,
    this.paddingBottom = 20.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 16, right: 16, top: 10, bottom: paddingBottom),
      decoration: const BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(35),
          bottomRight: Radius.circular(35),
        ),
      ),
      child: child,
    );
  }
}

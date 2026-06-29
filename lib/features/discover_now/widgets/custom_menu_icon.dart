import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class CustomMenuIcon extends StatelessWidget {
  const CustomMenuIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 20,
      height: 12,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 14,
            height: 2,
            color: AppColors.black,
          ),
          Container(
            width: 20,
            height: 2,
            color: AppColors.black,
          ),
          Container(
            width: 8,
            height: 2,
            color: AppColors.black,
          ),
        ],
      ),
    );
  }
}

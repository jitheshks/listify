import 'package:flutter/material.dart';
import 'package:listify/core/theme/app_colors.dart';

class SplashProgressIndicator extends StatelessWidget {
  const SplashProgressIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: LinearProgressIndicator(
        minHeight: 4,
        backgroundColor: AppColors.borderLight,
        color: AppColors.primary,
      ),
    );
  }
}
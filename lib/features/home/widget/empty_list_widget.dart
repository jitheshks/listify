import 'package:flutter/material.dart';
import 'package:listify/core/theme/app_text_styles.dart';

class EmptyListWidget extends StatelessWidget {
  final String imagePath;

  const EmptyListWidget({
    super.key,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Image.asset(
              imagePath,
              height: 180,
            ),

            const SizedBox(height: 24),

            Text(
              'Your list is empty',
              style: AppTextStyles.h2,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 12),

            Text(
              'Start adding items for your next shopping trip. Everything is saved locally on your device.',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
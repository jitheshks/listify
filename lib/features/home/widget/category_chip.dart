import 'package:flutter/material.dart';
import 'package:listify/core/theme/app_text_styles.dart';
import 'package:listify/core/utils/category_utils.dart';

class CategoryChip extends StatelessWidget {
  final String category;

  const CategoryChip({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final color = CategoryUtils.getCategoryColor(category);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: CategoryUtils.getCategoryBackgroundColor(category),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: color,
        ),
      ),
      child: Text(
        category,
        style: AppTextStyles.label.copyWith(
          color: color,
        ),
      ),
    );
  }
}
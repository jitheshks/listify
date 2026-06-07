import 'package:flutter/material.dart';
import 'package:listify/core/theme/app_colors.dart';
import 'package:listify/core/theme/app_text_styles.dart';

class CategoryDropdown extends StatelessWidget {
  final String value;
  final ValueChanged<String?> onChanged;

  const CategoryDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  static const categories = [
    'Fruits',
    'Vegetables',
    'Dairy',
    'Bakery',
    'Meat & Seafood',
    'Pantry',
    'Frozen Foods',
    'Beverages',
    'Snacks',
    'Household',
    'Personal Care',
    'Pet Supplies',
    'Electronics',
  ];

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        prefixIcon: const Icon(
          Icons.category_outlined,
          color: AppColors.primary,
        ),  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: const BorderSide(
      color: AppColors.borderLight,
      width: 1.5,
    ),
  ),
      ),

      
      icon: const Icon(Icons.keyboard_arrow_down),
      items: categories.map((category) {
        return DropdownMenuItem(
          value: category,
          child: Text(
            category,
            style: AppTextStyles.bodyLarge,
          ),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}
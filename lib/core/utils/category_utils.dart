import 'package:flutter/material.dart';
import 'package:listify/core/theme/app_colors.dart';

class CategoryUtils {
  CategoryUtils._();

  static const List<String> categories = [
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
    'Tools',
    'Home Appliances',
  ];

  static Color getCategoryColor(String category) {
    switch (category) {
      case 'Fruits':
      case 'Vegetables':
        return AppColors.produce;

      case 'Dairy':
        return AppColors.dairy;

      case 'Bakery':
        return AppColors.bakery;

      case 'Meat & Seafood':
        return AppColors.seafood;

      case 'Pantry':
        return AppColors.pantry;

      case 'Frozen Foods':
        return AppColors.frozen;

      case 'Beverages':
        return AppColors.beverages;

      case 'Snacks':
        return AppColors.warning;

      case 'Household':
        return AppColors.household;

      case 'Personal Care':
        return AppColors.personalCare;

      case 'Pet Supplies':
        return AppColors.petSupplies;

      case 'Electronics':
        return AppColors.electronics;

      case 'Tools':
        return AppColors.tools;

      case 'Home Appliances':
        return AppColors.homeAppliances;

      default:
        return AppColors.secondary;
    }
  }

  static Color getCategoryBackgroundColor(String category) {
    return getCategoryColor(category).withValues(alpha: 0.10);
  }
}

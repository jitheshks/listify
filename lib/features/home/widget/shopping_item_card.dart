import 'package:flutter/material.dart';
import 'package:listify/core/theme/app_colors.dart';
import 'package:listify/core/theme/app_text_styles.dart';
import 'package:listify/features/home/widget/category_chip.dart';

class ShoppingItemCard extends StatelessWidget {
  final String title;
  final String quantity;
  final String category;
  final Color? priorityColor;
  final bool isPurchased;
  final VoidCallback? onTap;
  final ValueChanged<bool?>? onChanged;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  const ShoppingItemCard({
    super.key,
    required this.title,
    required this.quantity,
    required this.category,
    this.priorityColor,
    required this.isPurchased,
    this.onTap,
    this.onChanged,
    this.onEdit,  this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = isPurchased
        ? AppColors.textSecondaryLight
        : AppColors.textPrimaryLight;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
Checkbox(
  value: isPurchased,
  onChanged: onChanged,

  fillColor:
      WidgetStateProperty.resolveWith(
    (states) {
      if (states.contains(
        WidgetState.selected,
      )) {
        return isPurchased
            ? Colors.grey
            : AppColors.primary;
      }

      return null;
    },
  ),
),

            const SizedBox(width: 6),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.h3.copyWith(
                            color: textColor,
                            decoration: isPurchased
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  Text(
                    quantity,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 12),

         Row(
  mainAxisSize: MainAxisSize.min,
  children: [

    if (!isPurchased && priorityColor != null) ...[
      Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(
          color: priorityColor,
          shape: BoxShape.circle,
        ),
      ),

      const SizedBox(width: 8),
    ],

    CategoryChip(
      category: category,
    ),

 if (!isPurchased) ...[
  const SizedBox(width: 6),

  IconButton(
    onPressed: onEdit,
    icon: const Icon(
      Icons.edit_outlined,
      size: 20,
    ),
    visualDensity: VisualDensity.compact,
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints(),
  ),

  IconButton(
    onPressed: onDelete,
    icon: const Icon(
      Icons.delete_outline_sharp,
      size: 20,
    ),
    visualDensity: VisualDensity.compact,
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints(),
  ),
] ,
  ],
),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:listify/core/theme/app_colors.dart';
import 'package:listify/core/theme/app_text_styles.dart';

class QuantitySelector extends StatelessWidget {
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const QuantitySelector({
    super.key,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

              Text(
  'Quantity',
  style: Theme.of(context).textTheme.labelLarge,
),

                const SizedBox(height: 8),

                Text(
                  quantity.toString(),
                  style: AppTextStyles.h1.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),

            const Spacer(),

            _QuantityButton(
              icon: Icons.remove,
              filled: false,
              onTap: onDecrement,
            ),

            const SizedBox(width: 12),

            _QuantityButton(
              icon: Icons.add,
              filled: true,
              onTap: onIncrement,
            ),
          ],
        ),
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  final IconData icon;
  final bool filled;
  final VoidCallback onTap;

  const _QuantityButton({
    required this.icon,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(100),
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: filled
              ? AppColors.primary
              : Colors.transparent,
          border: Border.all(
            color: AppColors.primary,
          ),
        ),
        child: Icon(
          icon,
          color: filled
              ? Colors.white
              : AppColors.primary,
        ),
      ),
    );
  }
}
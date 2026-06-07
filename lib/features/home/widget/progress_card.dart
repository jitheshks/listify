import 'package:flutter/material.dart';
import 'package:listify/core/theme/app_colors.dart';
import 'package:listify/core/theme/app_text_styles.dart';

class ProgressCardWidget extends StatelessWidget {
  final int totalItems;
  final int pendingItems;
  final int completedItems;

  const ProgressCardWidget({
    super.key,
    required this.totalItems,
    required this.pendingItems,
    required this.completedItems,
  });

  @override
  Widget build(BuildContext context) {
    final double progress =
        totalItems == 0 ? 0 : completedItems / totalItems;

    final int percentage = (progress * 100).round();

    return Card(
      elevation: .5,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
    side: const BorderSide(
      color: AppColors.borderLight,
      width: 1,
    ),
  ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              'GROCERY PROGRESS',
              style: AppTextStyles.label.copyWith(
                color: AppColors.textSecondaryLight,
              ),
            ),

            const SizedBox(height: 8),

            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [

                Expanded(
                  flex: 2,
                  child: Text(
                    '$percentage%\nComplete',
                    style: AppTextStyles.h1.copyWith(
                      color: AppColors.primary,
                      height: 1.1,
                      
                    ),
                  ),
                ),

                _StatItem(
                  value: totalItems.toString(),
                  label: 'Total',
                  color: AppColors.textPrimaryLight,
                ),

                const VerticalDivider(),

                _StatItem(
                  value: pendingItems.toString(),
                  label: 'Pending',
                  color: AppColors.danger,
                ),

                const VerticalDivider(),

                _StatItem(
                  value: completedItems.toString(),
                  label: 'Done',
                  color: AppColors.primary,
                ),
              ],
            ),

            const SizedBox(height: 18),

            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 10,
                backgroundColor: AppColors.secondary.withOpacity(.2),
                valueColor: const AlwaysStoppedAnimation(
                  AppColors.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final Color color;

  const _StatItem({
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: AppTextStyles.h2.copyWith(
              color: color,
            ),
          ),
          Text(
            label,
            style: AppTextStyles.bodyMedium,
          ),
        ],
      ),
    );
  }
}
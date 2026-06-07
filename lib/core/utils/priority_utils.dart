import 'package:flutter/material.dart';
import 'package:listify/core/enums/priority.dart';
import 'package:listify/core/theme/app_colors.dart';

class PriorityUtils {
  PriorityUtils._();

  static Color getColor(Priority priority) {
    switch (priority) {
      case Priority.low:
        return AppColors.success;

      case Priority.medium:
        return AppColors.warning;

      case Priority.high:
        return AppColors.danger;
    }
  }

  static String getLabel(Priority priority) {
    switch (priority) {
      case Priority.low:
        return 'LOW';

      case Priority.medium:
        return 'MEDIUM';

      case Priority.high:
        return 'HIGH';
    }
  }
}
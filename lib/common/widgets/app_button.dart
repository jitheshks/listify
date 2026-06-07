import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;
  final IconData? icon;
  final Color? backgroundColor;
  const AppButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.icon, this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: double.infinity,
      child: ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: backgroundColor,
    foregroundColor: Colors.white,
  ),
  onPressed: onPressed,
  child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon),
              const SizedBox(width: 8),
            ],

            Text(title),
          ],
        ),
      ),
    );
  }
}
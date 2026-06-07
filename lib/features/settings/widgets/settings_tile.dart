import 'package:flutter/material.dart';

class SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? trailingText;
  final VoidCallback? onTap;

  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    this.trailingText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(
          icon,
          size: 22,
        ),
        title: Text(title),
        trailing: trailingText != null
            ? Text(
                trailingText!,
                style: Theme.of(context).textTheme.bodySmall,
              )
            : const Icon(
                Icons.chevron_right,
                size: 18,
              ),
        onTap: onTap,
      ),
    );
  }
}
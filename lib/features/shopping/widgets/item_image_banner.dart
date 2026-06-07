import 'package:flutter/material.dart';

class ItemImageBanner extends StatelessWidget {
  final String imagePath;

  const ItemImageBanner({
    super.key,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: SizedBox(
        height: 220,
        width: double.infinity,
        child: Image.asset(
          imagePath,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
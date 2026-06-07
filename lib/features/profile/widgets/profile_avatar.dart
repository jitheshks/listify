import 'dart:io';

import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  final double radius;
  final VoidCallback? onTap;
  final File? imageFile;

  const ProfileAvatar({
    super.key,
    this.radius = 50,
    this.onTap,
    this.imageFile,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        CircleAvatar(
          radius: radius,

          backgroundImage:
              imageFile != null
                  ? FileImage(imageFile!)
                  : null,

          child: imageFile == null
              ? Icon(
                  Icons.person,
                  size: radius,
                )
              : null,
        ),

        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).colorScheme.primary,
            ),
            child: const Icon(
              Icons.edit,
              size: 16,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
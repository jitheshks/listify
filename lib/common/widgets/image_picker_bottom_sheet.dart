import 'package:flutter/material.dart';
import 'package:listify/core/theme/app_colors.dart';

class ImagePickerBottomSheet extends StatelessWidget {
  final VoidCallback onCameraTap;
  final VoidCallback onGalleryTap;

  const ImagePickerBottomSheet({
    super.key,
    required this.onCameraTap,
    required this.onGalleryTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.cardLight,
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.borderLight,
                borderRadius: BorderRadius.circular(20),
              ),
            ),

            const SizedBox(height: 24),

            Text(
              'Choose Profile Picture',
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 24),

            ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppColors.primary,
                child: Icon(
                  Icons.camera_alt_outlined,
                  color: Colors.white,
                ),
              ),
              title: Text(
                'Camera',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              onTap: onCameraTap,
            ),

            const SizedBox(height: 8),

            ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppColors.primary,
                child: Icon(
                  Icons.photo_library_outlined,
                  color: Colors.white,
                ),
              ),
              title: Text(
                'Gallery',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              onTap: onGalleryTap,
            ),
          ],
        ),
      ),
    );
  }
}
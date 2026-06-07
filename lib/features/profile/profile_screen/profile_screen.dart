import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:listify/common/providers/app_service_provider.dart';
import 'package:listify/common/services/image_service.dart';
import 'package:listify/common/widgets/app_appbar.dart';
import 'package:listify/common/widgets/app_button.dart';
import 'package:listify/common/widgets/app_confirmation_dialog.dart';
import 'package:listify/common/widgets/app_text_field.dart';
import 'package:listify/common/widgets/image_picker_bottom_sheet.dart';
import 'package:listify/core/routes/app_routes.dart';
import 'package:listify/core/theme/app_colors.dart';
import 'package:listify/features/profile/models/profile_model.dart';
import 'package:listify/features/profile/provider/profile_provider.dart';
import 'package:listify/features/profile/widgets/profile_avatar.dart';
import 'package:listify/features/shopping/provider/shopping_provider.dart';

class ProfileScreen extends ConsumerWidget {
  ProfileScreen({super.key,    this.isFirstSetup = false,});
  final bool isFirstSetup;
  final ImageService imageService = ImageService();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileProvider);

    final selectedImage = profileState.selectedImage;
debugPrint(
  'PROFILE -> '
  'name=${profileState.name}, '
  'age=${profileState.age}, '
  'bio=${profileState.bio}',
);
    return Scaffold(
      appBar: AppAppBar(
        title: 'Profile',
        showProfile: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: InkWell(
                  child: ProfileAvatar(imageFile: selectedImage, onTap: () {}),

                  onTap: () {
                    showModalBottomSheet(
                      backgroundColor: AppColors.cardLight,
                      context: context,
                      builder: (_) {
                        return ImagePickerBottomSheet(
                          onCameraTap: () async {
                            Navigator.pop(context);

                            final image = await imageService.pickFromCamera();

                            if (image != null) {
                              ref
                                  .read(profileProvider.notifier)
                                  .updateImage(image);
                            }
                          },

                          onGalleryTap: () async {
                            Navigator.pop(context);

                            final image = await imageService.pickFromGallery();

                            if (image != null) {
                              ref
                                  .read(profileProvider.notifier)
                                  .updateImage(image);
                            }
                          },
                        );
                      },
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),

              Text('Name', style: Theme.of(context).textTheme.labelLarge),

              const SizedBox(height: 8),

      AppTextField(
  initialValue: profileState.name,
    key: ValueKey(profileState.name),
  hintText: 'Enter Your Name',
  onChanged: (value) {
    ref.read(profileProvider.notifier)
        .updateName(value);
  },
),

              const SizedBox(height: 20),

              Text('Age', style: Theme.of(context).textTheme.labelLarge),

              const SizedBox(height: 8),

         AppTextField(
  initialValue: profileState.age,

  key: ValueKey(profileState.age),
  hintText: 'Enter Your Age',
  keyboardType: TextInputType.number,
  inputFormatters: [
    FilteringTextInputFormatter.digitsOnly,
    LengthLimitingTextInputFormatter(2),
  ],
  onChanged: (value) {
    ref.read(profileProvider.notifier)
        .updateAge(value);
  },
),
              const SizedBox(height: 20),

              Text(
                'Bio / Description',
                style: Theme.of(context).textTheme.labelLarge,
              ),

              const SizedBox(height: 8),
AppTextField(
  initialValue: profileState.bio,
    key: ValueKey(profileState.bio),
  hintText: 'Tell us about yourself...',
  maxLines: 4,
  onChanged: (value) {
    ref.read(profileProvider.notifier)
        .updateBio(value);
  },
),

              const SizedBox(height: 25),

              if (isFirstSetup) ...[
                SizedBox(height: 50),
                AppButton(
                  title: 'Save & Continue',
                  icon: Icons.arrow_forward,
                  onPressed: () async {
                    final age = int.tryParse(profileState.age);

                    if (profileState.name.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please enter your name')),
                      );
                      return;
                    }

                    if (age == null || age <= 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter a valid age'),
                        ),
                      );
                      return;
                    }

                    final profile = ProfileModel(
                      name: profileState.name.trim(),
                      age: age,
                      bio: profileState.bio.trim(),
                      imagePath: profileState.selectedImage?.path,
                    );

                    try {
                      await ref
                          .read(profileProvider.notifier)
                          .saveProfile(profile);

                      await ref
                          .read(profileProvider.notifier)
                          .setProfileSetup(true);

                      if (context.mounted) {
                        AppRoutes.goToMain(context);
                      }
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Failed to save profile: $e')),
                        );
                      }
                    }
                  },
                ),
              ] else ...[
  AppButton(
    title: 'Update Profile',
    icon: Icons.save_outlined,
    onPressed: () async {
      final age =
          int.tryParse(profileState.age);

      if (profileState.name.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Please enter your name',
            ),
          ),
        );
        return;
      }

      if (age == null || age <= 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Please enter a valid age',
            ),
          ),
        );
        return;
      }

      final profile = ProfileModel(
        name: profileState.name.trim(),
        age: age,
        bio: profileState.bio.trim(),
        imagePath:
            profileState.selectedImage?.path,
      );

      try {
        await ref
            .read(profileProvider.notifier)
            .saveProfile(profile);

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Profile updated successfully',
              ),
            ),
          );

          Navigator.pop(context);
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Failed to update profile: $e',
              ),
            ),
          );
        }
      }
    },
  ),

  const SizedBox(height: 16),

  AppButton(
    title: 'Logout & Clear Data',
    icon: Icons.delete_forever,
    backgroundColor: AppColors.danger,
    onPressed: () {
  showDialog(
    context: context,
    builder: (_) {
      return AppConfirmationDialog(
        title: 'Logout & Clear Data',
        message:
            'This will permanently erase all saved data and reset the app.',
        confirmText: 'Delete',
       onConfirm: () async {
  await ref
      .read(appServiceProvider)
      .clearAllData();

  ref.invalidate(profileProvider);
  ref.invalidate(shoppingProvider);

  if (context.mounted) {
    AppRoutes.goToSplash(context);
  }
},
      );
    },
  );
},
  ),

  const SizedBox(height: 18),

  Center(
    child: Text(
      'Warning: This action permanently erases all local data and exits the application. This cannot be undone.',
      textAlign: TextAlign.center,
      style: Theme.of(context)
          .textTheme
          .bodySmall
          ?.copyWith(
            color: AppColors.danger,
            fontWeight: FontWeight.w600,
          ),
    ),
  ),
],     ],
          ),
        ),
      ),
    );
  }
}

import 'dart:io';

import 'package:listify/features/profile/models/profile_model.dart';

class ProfileState {
  final ProfileModel? profile;
  final File? selectedImage;
  final bool isProfileSetup;

  final String name;
  final String age;
  final String bio;

  const ProfileState({
    this.profile,
    this.selectedImage,
    this.isProfileSetup = false,
    this.name = '',
    this.age = '',
    this.bio = '',
  });

  ProfileState copyWith({
    ProfileModel? profile,
    File? selectedImage,
    bool? isProfileSetup,
    String? name,
    String? age,
    String? bio,
  }) {
    return ProfileState(
      profile: profile ?? this.profile,
      selectedImage:
          selectedImage ?? this.selectedImage,
      isProfileSetup:
          isProfileSetup ?? this.isProfileSetup,
      name: name ?? this.name,
      age: age ?? this.age,
      bio: bio ?? this.bio,
    );
  }
}
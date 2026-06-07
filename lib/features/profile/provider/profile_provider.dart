import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:listify/features/profile/models/profile_model.dart';
import 'package:listify/features/profile/models/profile_state.dart';
import 'package:listify/features/profile/services/profile_service.dart';

final profileServiceProvider = Provider<ProfileService>((ref) {
  return ProfileService();
});

final profileProvider = NotifierProvider<ProfileNotifier, ProfileState>(
  ProfileNotifier.new,
);

class ProfileNotifier extends Notifier<ProfileState> {
  late final ProfileService _service;

  @override
  ProfileState build() {
    _service = ref.read(profileServiceProvider);

    final profile = _service.getProfile();

    final isProfileSetup = _service.isProfileSetup();

    return ProfileState(
      profile: profile,
      selectedImage: profile?.imagePath != null
          ? File(profile!.imagePath!)
          : null,
      isProfileSetup: isProfileSetup,
      name: profile?.name ?? '',
      age: profile?.age.toString() ?? '',
      bio: profile?.bio ?? '',
    );
  }

  Future<void> saveProfile(ProfileModel profile) async {
    await _service.saveProfile(profile);

    state = state.copyWith(
      profile: profile,
      name: profile.name,
      age: profile.age.toString(),
      bio: profile.bio,
    );
  }

  void updateImage(File image) {
    state = state.copyWith(selectedImage: image);
  }

  void updateName(String value) {
    state = state.copyWith(name: value);
  }

  void updateAge(String value) {
    state = state.copyWith(age: value);
  }

  void updateBio(String value) {
    state = state.copyWith(bio: value);
  }

  Future<void> clearProfile() async {
    await _service.clearProfile();

    state = const ProfileState();
  }

  Future<void> setProfileSetup(bool value) async {
    await _service.setProfileSetup(value);

    state = state.copyWith(isProfileSetup: value);
  }

  ProfileModel? get profile {
    return state.profile;
  }

  File? get selectedImage {
    return state.selectedImage;
  }

  bool get isProfileSetup {
    return state.isProfileSetup;
  }
}

import 'package:hive_flutter/hive_flutter.dart';
import 'package:listify/common/services/hive_service.dart';
import 'package:listify/features/profile/models/profile_model.dart';

class ProfileService {
  final Box _profileBox = Hive.box(HiveService.profileBox);

  Future<void> saveProfile(ProfileModel profile) async {
    await _profileBox.put('profile', profile.toMap());
  }

  ProfileModel? getProfile() {
    final data = _profileBox.get('profile');

    if (data == null) {
      return null;
    }

    return ProfileModel.fromMap(data);
  }

  Future<void> setProfileSetup(bool value) async {
    await _profileBox.put('isProfileSetup', value);
  }

  bool isProfileSetup() {
    return _profileBox.get('isProfileSetup', defaultValue: false) as bool;
  }

  Future<void> clearProfile() async {
    await _profileBox.clear();
  }
}

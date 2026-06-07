import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String profileBox = 'profile_box';
  static const String shoppingBox = 'shopping_box';

  static Future<void> init() async {
    await Hive.initFlutter();

    await Hive.openBox(profileBox);
    await Hive.openBox(shoppingBox);
  }
}
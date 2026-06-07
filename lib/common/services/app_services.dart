import 'package:hive_flutter/hive_flutter.dart';
import 'package:listify/common/services/hive_service.dart';

class AppService {
  Future<void> clearAllData() async {
    await Hive.box(HiveService.profileBox)
        .clear();

    await Hive.box(HiveService.shoppingBox)
        .clear();
  }
}
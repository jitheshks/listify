import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:listify/common/services/hive_service.dart';
import 'package:listify/core/routes/route_names.dart';

final splashProvider = FutureProvider<String>((ref) async {
  await Future.delayed(
    const Duration(seconds: 2),
  );


  final profileBox =
      Hive.box(HiveService.profileBox);

  final isProfileSetup = profileBox.get(
    'isProfileSetup',
    defaultValue: false,
  ) as bool;

  return isProfileSetup
      ? RouteNames.main
      : RouteNames.profile;
});
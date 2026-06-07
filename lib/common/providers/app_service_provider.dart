import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:listify/common/services/app_services.dart';

final appServiceProvider =
    Provider<AppService>((ref) {
  return AppService();
});
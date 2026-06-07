import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:listify/common/services/hive_service.dart';
import 'package:listify/core/routes/app_router.dart';
import 'package:listify/core/theme/app_theme.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

await HiveService.init();
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
  routerConfig: appRouter,
  theme: AppTheme.lightTheme,
  darkTheme: AppTheme.darkTheme,
  debugShowCheckedModeBanner: false,
);
  }
}
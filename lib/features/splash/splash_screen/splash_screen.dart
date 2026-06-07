import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:listify/core/constants/app_assets.dart';
import 'package:listify/core/theme/app_text_styles.dart';
import 'package:listify/features/splash/provider/splash_provider.dart';
import 'package:listify/features/splash/widgets/splash_progress_indicator.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(
      splashProvider,
      (_, next) {
        next.whenData((route) {
          context.go(route);
        });
      },
    );

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 40,
            vertical: 24,
          ),
          child: Column(
            children: [
              const Spacer(),

              Image.asset(
                AppAssets.appLogoLight,
                height: 120,
              ),

              const SizedBox(height: 24),

              Text(
                'Listify',
                style: Theme.of(context).textTheme.displayLarge,
              ),

              const SizedBox(height: 12),

              Text(
                'Shop simpler, live better.',
                style: AppTextStyles.bodyLarge,
              ),

              const Spacer(),

              const SplashProgressIndicator(),

              const SizedBox(height: 24),

              Text(
                'Secure & Private',
                style: AppTextStyles.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
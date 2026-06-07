import 'package:go_router/go_router.dart';
import 'package:listify/features/main/main_screen/main_screen.dart';
import 'package:listify/features/profile/profile_screen/profile_screen.dart';
import 'package:listify/features/shopping/shopping_form_screen/shopping_form_screen.dart';
import 'package:listify/features/splash/splash_screen/splash_screen.dart';

import 'route_names.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: RouteNames.splash,

  routes: [
    GoRoute(
      path: RouteNames.splash,
      builder: (context, state) => const SplashScreen(),
    ),

    GoRoute(
      path: RouteNames.main,
      builder: (context, state) => const MainScreen(),
    ),

   GoRoute(
  path: RouteNames.profile,
  builder: (context, state) {
    final isFirstSetup =
        state.extra as bool? ?? false;

    return ProfileScreen(
      isFirstSetup: isFirstSetup,
    );
  },
),

   GoRoute(
  path: RouteNames.shoppingForm,
  builder: (context, state) {
    final isEdit =
        state.extra as bool? ?? false;

    return ShoppingFormScreen(
      isEdit: isEdit,
    );
  },
),
  ],
);
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:listify/core/routes/route_names.dart';

class AppRoutes {

static void goToSplash(
  BuildContext context,
) {
  context.go(RouteNames.splash);
}

  static void goToMain(BuildContext context) {
    context.go(RouteNames.main);
  }

  static void goToProfile(
    BuildContext context, {
    bool isFirstSetup = false,
  }) {
    context.push(
      RouteNames.profile,
      extra: isFirstSetup,
    );
  }
static void goToShoppingForm(
  BuildContext context, {
  bool isEdit = false,
}) {
  context.push(
    RouteNames.shoppingForm,
    extra: isEdit,
  );
}

  static void back(BuildContext context) {
    context.pop();
  }
}
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:study_assistant/core/utils/functions/startup_fuctions.dart';
import 'package:study_assistant/features/auth/data/models/user_model.dart';

import '../utils/app_router.dart';

class AppNavigationHelper {
  static Future<void> handleStartup(BuildContext context) async {
    if (!getOnBoardingSeen()) {
      context.go(AppRouter.onBoardingRoute);
      return;
    }

    final user = await getLoggedInUser();

    if (!context.mounted) return;

    if (user != null) {
      context.go(AppRouter.mainLayoutRoute, extra: user);
    } else {
      context.go(AppRouter.loginRoute);
    }
  }
}

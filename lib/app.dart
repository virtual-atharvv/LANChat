import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanchat/core/constants/app_constants.dart';
import 'package:lanchat/core/theme/app_theme.dart';
import 'package:lanchat/presentation/router/app_router.dart';

/// Root Material 3 application shell wired to Riverpod + GoRouter.
class LanChatApp extends ConsumerWidget {
  const LanChatApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      routerConfig: router,
    );
  }
}

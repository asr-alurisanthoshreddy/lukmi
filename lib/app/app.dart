import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../features/auth/presentation/providers/auth_provider.dart';
import '../features/auth/presentation/screens/auth_screen.dart';
import '../features/navigation/presentation/screens/main_navigation_screen.dart';
import '../features/onboarding/presentation/screens/language_selection_screen.dart';

class LukmiApp extends ConsumerWidget {
  const LukmiApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    Widget homeWidget;

    if (authState.isLoading) {
      homeWidget = const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: CircularProgressIndicator(color: AppColors.pink),
        ),
      );
    } else if (authState.user == null || !authState.user!.isAuthenticated) {
      homeWidget = const AuthScreen();
    } else if (!authState.user!.isOnboardingCompleted) {
      homeWidget = const LanguageSelectionScreen();
    } else {
      homeWidget = const MainNavigationScreen();
    }

    return MaterialApp(
      title: 'Lukmi',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: homeWidget,
    );
  }
}

import 'package:flutter/material.dart';

import 'data/models.dart';
import 'screens/home_shell.dart';
import 'screens/language_screen.dart';
import 'screens/login_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/role_select_screen.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(SaathiApp(state: AppState()));
}

class SaathiApp extends StatelessWidget {
  const SaathiApp({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: state,
      child: Builder(builder: (context) {
        final s = AppScope.of(context);
        return MaterialApp(
          title: 'Saathi',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(s.largeText ? 1.2 : 1.0),
            ),
            child: child!,
          ),
          home: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: KeyedSubtree(
              key: ValueKey(s.stage),
              child: switch (s.stage) {
                Stage.language => const LanguageScreen(),
                Stage.onboarding => const OnboardingScreen(),
                Stage.role => const RoleSelectScreen(),
                Stage.login => const LoginScreen(),
                Stage.home => const HomeShell(),
              },
            ),
          ),
        );
      }),
    );
  }
}

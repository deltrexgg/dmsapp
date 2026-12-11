import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
import 'screens/main_shell.dart';
import 'screens/splash_screen.dart';

/// Top-level named routes. The restaurant detail screen is pushed directly
/// with its Restaurant object, so it isn't in this table.
class Routes {
  Routes._();

  static const splash = '/';
  static const login = '/login';
  static const main = '/main';

  static final Map<String, WidgetBuilder> table = {
    splash: (_) => const SplashScreen(),
    login: (_) => const LoginScreen(),
    main: (_) => const MainShell(),
  };
}

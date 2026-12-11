import 'package:flutter/material.dart';

import 'screens/detail_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/splash_screen.dart';

/// Every screen in the demo is registered here.
/// To add a Figma screen: create it in lib/screens/, add a name below,
/// and add it to [table].
class Routes {
  Routes._();

  static const splash = '/';
  static const login = '/login';
  static const home = '/home';
  static const detail = '/detail';

  static final Map<String, WidgetBuilder> table = {
    splash: (_) => const SplashScreen(),
    login: (_) => const LoginScreen(),
    home: (_) => const HomeScreen(),
    detail: (_) => const DetailScreen(),
  };
}

import 'dart:async';

import 'package:flutter/material.dart';

import '../routes.dart';

/// Placeholder: replace with the Figma splash design.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, Routes.login);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: scheme.primary,
      body: Center(
        child: Text(
          'DMS',
          style: Theme.of(context)
              .textTheme
              .displayMedium
              ?.copyWith(color: scheme.onPrimary, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

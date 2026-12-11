import 'package:flutter/material.dart';

import 'routes.dart';
import 'theme/app_theme.dart';

class DmsApp extends StatelessWidget {
  const DmsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DMS',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      initialRoute: Routes.splash,
      routes: Routes.table,
    );
  }
}

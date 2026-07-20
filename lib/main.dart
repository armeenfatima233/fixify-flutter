import 'package:flutter/material.dart';

import 'core/app_router.dart';
import 'core/routing.dart';
import 'core/theme/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fixify',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: AppColors.primary, useMaterial3: true),
      initialRoute: AppRoutes.splash,
      routes: appRoutes,
    );
  }
}

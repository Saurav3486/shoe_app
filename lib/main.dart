import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test/core/theme/app_theme.dart';
import 'package:test/routes/app_routes.dart';
import 'package:test/routes/name_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Shoe Shop',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system, // Supports both based on system setting
      initialRoute: NameRoutes.home,
      routes: AppRoutes.routes,
      debugShowCheckedModeBanner: false,
    );
  }
}

import 'package:ecomm_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

import 'root.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: AppTheme.light,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      title: '',
      home:  Root(),
    );
  }
}
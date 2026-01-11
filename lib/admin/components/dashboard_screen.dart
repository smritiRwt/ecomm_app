import 'package:ecomm_app/core/theme/app_styles.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("Dashboard Screen", style: AppStyles.h2));
  }
}
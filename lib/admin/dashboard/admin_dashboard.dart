import 'package:ecomm_app/admin/components/category_screen.dart';
import 'package:ecomm_app/admin/components/dashboard_screen.dart';
import 'package:ecomm_app/controllers/admin/admin_dashboard.dart';
import 'package:ecomm_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../shared/layout/sidebar.dart';
import '../../core/theme/app_styles.dart';

class AdminDashboard extends StatelessWidget {
  final DashboardController controller = Get.put(DashboardController());

   AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primary,
      body: Row(
        children: [
          // Sidebar with selectedMenu reactive
          Obx(() => SideBar(
                selectedMenu: controller.selectedMenu.value,
                onMenuTap: (menu) {
                  controller.changeMenu(menu);
                },
              )),

          // Main content
          Expanded(
            child: Container(
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.card,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(2, 2),
                  ),
                ],
              ),
              child: Obx(() => _getScreen(controller.selectedMenu.value)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _getScreen(String menu) {
    switch (menu) {
      case "Dashboard":
        return DashboardScreen();
      case "Category":
        return CategoryScreen();
      case "Sub Category":
        return Center(child: Text("Sub Category Screen", style: AppStyles.h2));
      case "Products":
        return Center(child: Text("Products Screen", style: AppStyles.h2));
      case "Orders":
        return Center(child: Text("Orders Screen", style: AppStyles.h2));
      case "Customers":
        return Center(child: Text("Customers Screen", style: AppStyles.h2));
      case "Settings":
        return Center(child: Text("Settings Screen", style: AppStyles.h2));
      default:
        return Center(child: Text("Dashboard Screen", style: AppStyles.h2));
    }
  }
}

import 'package:flutter/material.dart';
import '../../core/theme/app_styles.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/strings.dart';

class SideBar extends StatelessWidget {
  final Function(String) onMenuTap;
  final String selectedMenu; 

  const SideBar({
    super.key,
    required this.onMenuTap,
    required this.selectedMenu,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      padding: EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(2, 0))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Row(
              children: [
                Icon(Icons.shop_two_outlined, color: Colors.white),
                SizedBox(width: 8),
                Text(Strings.appName, style: AppStyles.h2.copyWith(color: Colors.white)),
              ],
            ),
          ),
          Divider(color: Colors.white70, thickness: 0.1),

          // Menu items
          _buildMenuItem(Strings.dashboard, Icons.data_saver_off_outlined),
          _buildMenuItem(Strings.category, Icons.category_outlined),
          _buildMenuItem(Strings.subCategory, Icons.subject_outlined),
          _buildMenuItem(Strings.products, Icons.inventory_2_outlined),
          _buildMenuItem(Strings.orders, Icons.shopping_bag_outlined),
          _buildMenuItem(Strings.customers, Icons.people_outline),
          _buildMenuItem(Strings.settings, Icons.settings_outlined),
        ],
      ),
    );
  }

  Widget _buildMenuItem(String title, IconData icon) {
    final bool isSelected = title == selectedMenu;

    return InkWell(
      onTap: () => onMenuTap(title),
      hoverColor: Colors.white24,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? Colors.black : Colors.white),
            SizedBox(width: 16),
            Text(
              title,
              style: TextStyle(
                color: isSelected ? Colors.black : Colors.white,
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

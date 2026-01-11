import 'package:ecomm_app/admin/dashboard/admin_dashboard.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class Root extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      // Web → Admin Dashboard with Sidebar
      return AdminDashboard();
    }
    return Center(child: Text("Customer app"));
  }
}

import 'package:get/get.dart';

class DashboardController extends GetxController {
  // Selected menu item (reactive)
  var selectedMenu = "Dashboard".obs;

  // Function to change selected menu
  void changeMenu(String menu) {
    selectedMenu.value = menu;
  }
}

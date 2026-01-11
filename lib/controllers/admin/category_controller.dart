import 'package:ecomm_app/core/constants/strings.dart';
import 'package:ecomm_app/models/admin/category.dart';
import 'package:get/get.dart';

class CategoryController extends GetxController {
  var categories = <Category>[].obs;

  // Pagination
  var currentPage = 1.obs;
  var rowsPerPage = 5.obs;

  @override
  void onInit() {
    super.onInit();

    if (categories.isEmpty) {
      addCategory("Electronics", "All electronic items", Strings.product);
      addCategory("Clothing", "Men and Women clothing", Strings.product);
      addCategory("Books", "All types of books", Strings.product);
      addCategory("Mobiles", "Smartphones and accessories", Strings.product);
      addCategory("Shoes", "Men and Women footwear", Strings.product);
      addCategory("Watches", "Smart and analog watches", Strings.product);
      addCategory("Home Decor", "Furniture and decoration items", Strings.product);
    }
  }

  // Computed paginated list
  List<Category> get paginatedCategories {
    final start = (currentPage.value - 1) * rowsPerPage.value;
    final end = start + rowsPerPage.value;
    return categories.sublist(
      start,
      end > categories.length ? categories.length : end,
    );
  }

  int get totalPages =>
      (categories.length / rowsPerPage.value).ceil();

  void nextPage() {
    if (currentPage.value < totalPages) {
      currentPage.value++;
    }
  }

  void previousPage() {
    if (currentPage.value > 1) {
      currentPage.value--;
    }
  }

  void changeRowsPerPage(int value) {
    rowsPerPage.value = value;
    currentPage.value = 1;
  }

  // CRUD
  void addCategory(String title, String description, String image) {
    final id = categories.isEmpty ? 1 : categories.last.id + 1;
    categories.add(Category(id: id, title: title, description: description, image: image));
  }

  void editCategory(int id, String newTitle, String newDescription, String newImage) {
    final index = categories.indexWhere((cat) => cat.id == id);
    if (index != -1) {
      categories[index] = Category(
        id: id,
        title: newTitle,
        description: newDescription,
        image: newImage,
      );
    }
  }

  void deleteCategory(int id) {
    categories.removeWhere((cat) => cat.id == id);
    if (currentPage.value > totalPages && totalPages > 0) {
      currentPage.value = totalPages;
    }
  }

  void addOrUpdateCategory({
  int? id,
  required String title,
  required String description,
  required String image,
  required bool isEdit,
}) {
  if (isEdit) {
    final index = categories.indexWhere((c) => c.id == id);
    categories[index] =
        Category(id: id!, title: title, description: description, image: image);
  } else {
    final newId = categories.isEmpty ? 1 : categories.last.id + 1;
    categories.add(
        Category(id: newId, title: title, description: description, image: image));
  }
}

}

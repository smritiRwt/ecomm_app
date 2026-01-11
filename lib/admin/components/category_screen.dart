import 'package:ecomm_app/admin/components/add_category.dart';
import 'package:ecomm_app/core/constants/strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecomm_app/controllers/admin/category_controller.dart';
import 'package:ecomm_app/core/theme/app_styles.dart';
import 'package:ecomm_app/core/theme/app_theme.dart';
import 'package:ecomm_app/shared/widgets/app_button.dart';

class CategoryScreen extends StatelessWidget {
  CategoryScreen({super.key});

  final CategoryController controller = Get.put(CategoryController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: Colors.grey.shade200),
        ),
        title: Text(
          "Categories",
          style: AppStyles.h3.copyWith(color: AppTheme.textPrimary),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: AppButton(
              text: "Add Category",
              icon: Icons.add,
              onPressed: () {
                Get.dialog(const CategoryFormDialog());
              },
              type: ButtonType.outline,
              textColor: AppTheme.primary,
              iconColor: AppTheme.card,
              borderRadius: 8,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            ),
          )
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Obx(() {
            if (controller.categories.isEmpty) {
              return Center(child: Text("No categories found", style: AppStyles.h2));
            }
        
            return Column(
              children: [
                // Table
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: DataTable(
                    dividerThickness: 0.5,
                    headingRowHeight: 52,
                    dataRowHeight: 68,
                    headingRowColor:
                        WidgetStateProperty.all(Colors.grey.shade50),
                    columns: [
                      _col("ID"),
                      _col("Image"),
                      _col("Title"),
                      _col("Description"),
                      _col("Actions"),
                    ],
                    rows: controller.paginatedCategories.map((cat) {
                      return DataRow(
                        cells: [
                          DataCell(Text(cat.id.toString(),
                              style: AppStyles.body.copyWith(color: Colors.black))),
        
                          DataCell(
                            ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Image.network(
                                cat.image,
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
        
                          DataCell(Text(cat.title,
                              style: AppStyles.body.copyWith(
                                  fontWeight: FontWeight.w600))),
        
                          DataCell(
                            SizedBox(
                              width: 300,
                              child: Text(
                                cat.description,
                                style: AppStyles.body.copyWith(color: Colors.black),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
        
                          DataCell(
                            Row(
                              children: [
                                IconButton(
                                  icon: Icon(Icons.edit, color: AppTheme.secondary),
                                  onPressed: () {
                                   Get.dialog(
                                      CategoryFormDialog(
                                        isEdit: true,
                                        id: cat.id,
                                        title: cat.title,
                                        description: cat.description,
                                        image: cat.image,
                                      ),
                                    );
                                  },
                                ),
                                IconButton(
                                  icon: Icon(Icons.delete, color: Colors.redAccent),
                                  onPressed: () {
                                    controller.deleteCategory(cat.id);
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
        
                const SizedBox(height: 16),
        
                // Pagination Bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                   Row(
  children: [
    Text(
      "Rows per page",
      style: AppStyles.body.copyWith(
        color: Colors.grey.shade700,
        fontWeight: FontWeight.w500,
      ),
    ),
    const SizedBox(width: 12),

    Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
        color: Colors.white,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: controller.rowsPerPage.value,
          borderRadius: BorderRadius.circular(8),
          icon: Icon(Icons.keyboard_arrow_down,
              color: Colors.grey.shade600),
          items: [5, 10, 20].map((e) {
            return DropdownMenuItem(
              value: e,
              child: Text(
                e.toString(),
                style: AppStyles.body.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) controller.changeRowsPerPage(value);
          },
        ),
      ),
    ),
  ],
),

        
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.chevron_left),
                          onPressed: controller.previousPage,
                        ),
                        Text(
                          "Page ${controller.currentPage.value} of ${controller.totalPages}",
                          style: AppStyles.body,
                        ),
                        IconButton(
                          icon: const Icon(Icons.chevron_right),
                          onPressed: controller.nextPage,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            );
          }),
        ),
      ),
    );
  }

  DataColumn _col(String text) {
    return DataColumn(
      label: Text(
        text,
        style: AppStyles.body.copyWith(
          fontWeight: FontWeight.w600,
          color: Colors.grey.shade700,
        ),
      ),
    );
  }
}

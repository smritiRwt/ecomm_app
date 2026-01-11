import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ecomm_app/controllers/admin/category_controller.dart';
import 'package:ecomm_app/core/theme/app_theme.dart';
import 'package:ecomm_app/core/theme/app_styles.dart';
import 'package:ecomm_app/shared/widgets/app_button.dart';

class CategoryFormDialog extends StatefulWidget {
  final bool isEdit;
  final int? id;
  final String? title;
  final String? description;
  final String? image;

  const CategoryFormDialog({
    super.key,
    this.isEdit = false,
    this.id,
    this.title,
    this.description,
    this.image,
  });

  @override
  State<CategoryFormDialog> createState() => _CategoryFormDialogState();
}

class _CategoryFormDialogState extends State<CategoryFormDialog> {
  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  File? selectedImage;

  final CategoryController controller = Get.find();

  @override
  void initState() {
    super.initState();
    if (widget.isEdit) {
      titleCtrl.text = widget.title ?? "";
      descCtrl.text = widget.description ?? "";
    }
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() => selectedImage = File(image.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 420,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              blurRadius: 40,
              color: Colors.black.withAlpha(10),
            )
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.isEdit ? "Edit Category" : "Add Category",
              style: AppStyles.h3,
            ),
            const SizedBox(height: 20),
  _input("Category Title", titleCtrl),
            const SizedBox(height: 12),
            _input("Description", descCtrl, maxLines: 3),

            const SizedBox(height: 24),
            // Image Picker
            GestureDetector(
              onTap: pickImage,
              child: Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppTheme.card,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Stack(
  children: [
    // Image or Placeholder
    Container(
      width: double.infinity,
      height: 160,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: selectedImage != null
          ? ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(selectedImage!, fit: BoxFit.cover),
            )
          : widget.image != null
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(widget.image!, fit: BoxFit.cover),
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.cloud_upload_outlined,
                        size: 32, color: Colors.grey),
                    const SizedBox(height: 8),
                    Text("Upload Image",
                        style: TextStyle(color: Colors.grey.shade600)),
                  ],
                ),
    ),

    // ❌ Delete Button
    if (selectedImage != null || widget.image != null)
      Positioned(
        top: 8,
        right: 8,
        child: InkWell(
          onTap: () {
            setState(() {
              selectedImage = null;
            });
          },
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                )
              ],
            ),
            child: const Icon(
              Icons.delete_outline,
              size: 16,
              color: Colors.black,
            ),
          ),
        ),
      ),
  ],
),

              ),
            ),

            const SizedBox(height: 20),

  
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Get.back(),
                    style: OutlinedButton.styleFrom(
                      surfaceTintColor: AppTheme.card,
                      shadowColor: AppTheme.card,
                      foregroundColor: AppTheme.card,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text("Cancel",style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      color: AppTheme.primary
                    ),),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AppButton(
                    padding: EdgeInsets.symmetric(vertical: 22,horizontal: 12),
                    text: widget.isEdit ? "Update" : "Add",
                    onPressed: () {
                      controller.addOrUpdateCategory(
                        id: widget.id,
                        title: titleCtrl.text,
                        description: descCtrl.text,
                        image: selectedImage?.path ?? widget.image ?? "",
                        isEdit: widget.isEdit,
                      );
                      Get.back();
                    },
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _input(String hint, TextEditingController ctrl,
      {int maxLines = 1}) {
    return TextFormField(
      controller: ctrl,
      maxLines: maxLines,
      style: AppStyles.body.copyWith(
        fontSize: 14
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: AppStyles.body.copyWith(
          color: Colors.grey.shade500,
          fontSize: 13
        ),
        filled: true,
        hoverColor: AppTheme.card,
        fillColor: AppTheme.background,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            
        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
      ),
    );
  }
}

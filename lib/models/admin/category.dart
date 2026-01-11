import 'package:get/get.dart';

class Category {
  final int id;
  final String title;
  final String description;
  final String image; // image URL or asset path

  Category({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
  });
}

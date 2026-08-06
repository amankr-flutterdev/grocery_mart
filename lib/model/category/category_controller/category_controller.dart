import 'package:get/get.dart';

class CategoryItem {
  final String id;
  final String name;
  final String imagePath;
  final String itemCount;

  CategoryItem({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.itemCount,
  });
}

class CategoryController extends GetxController {
  final categories = <CategoryItem>[
    CategoryItem(id: 'veg', name: 'Vegetables', imagePath: 'assets/models/vegetable.png', itemCount: '120+ items'),
    CategoryItem(id: 'fruits', name: 'Fruits', imagePath: 'assets/models/fruit.png', itemCount: '100+ items'),
    CategoryItem(id: 'dairy', name: 'Dairy & Eggs', imagePath: 'assets/models/dairy.png', itemCount: '80+ items'),
    CategoryItem(id: 'groceries', name: 'Groceries', imagePath: 'assets/models/groce.png', itemCount: '200+ items'),
    CategoryItem(id: 'household', name: 'Household', imagePath: 'assets/models/house.png', itemCount: '150+ items'),
    CategoryItem(id: 'beverages', name: 'Beverages', imagePath: 'assets/models/beverage.png', itemCount: '60+ items'),
    CategoryItem(id: 'snacks', name: 'Snacks & Munchies', imagePath: 'assets/models/tri.webp', itemCount: '120+ items'),
    CategoryItem(id: 'personal', name: 'Personal Care', imagePath: 'assets/models/caree.png', itemCount: '100+ items'),
    CategoryItem(id: 'baby', name: 'Baby Care', imagePath: 'assets/models/babycare.png', itemCount: '80+ items'),
    CategoryItem(id: 'packaged', name: 'Packaged Foods', imagePath: 'assets/models/ffood.webp', itemCount: '150+ items'),
    CategoryItem(id: 'cleaning', name: 'Cleaning Essentials', imagePath: 'assets/models/clean.png', itemCount: '60+ items'),
    CategoryItem(id: 'pet', name: 'Pet Care', imagePath: 'assets/models/dog.png', itemCount: '40+ items'),
    CategoryItem(id: 'bakery', name: 'Bakery', imagePath: 'assets/models/cake.png', itemCount: '100+ items'),
    CategoryItem(id: 'frozen', name: 'Frozen Food', imagePath: 'assets/models/frozenn.png', itemCount: '80+ items'),
    CategoryItem(id: 'meat', name: 'Meat & Seafood', imagePath: 'assets/models/meatt.png', itemCount: '60+ items'),
  ].obs;

  final cartCount = 5.obs;

  void openCategorySection(CategoryItem category) {
    Get.toNamed('/category-products', arguments: {'id': category.id, 'name': category.name});
  }

  void openCartScreen() {
    Get.toNamed('/cart');
  }

  void openNotificationSearch() {}
}

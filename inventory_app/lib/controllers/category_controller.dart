import 'package:get/get.dart';
import '../models/category_model.dart';
import '../services/category_service.dart';

class CategoryController extends GetxController {

  final CategoryService service = CategoryService();

  var categories = <CategoryModel>[].obs;

  var loading = false.obs;

  @override
  void onInit() {
    getData();
    super.onInit();
  }

  Future<void> getData() async {

    loading.value = true;

    categories.value = await service.getCategories();

    loading.value = false;
  }

  Future<void> add(String name) async {

    await service.addCategory(name);

    getData();
  }

Future<void> updateCategory(int id, String name) async {

    await service.updateCategory(id,name);

    getData();
  }

  Future<void> delete(int id) async {

    await service.deleteCategory(id);

    getData();
  }

}
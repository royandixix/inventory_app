import 'package:get/get.dart';

import '../models/item_model.dart';
import '../services/item_service.dart';

class ItemController extends GetxController {

  final ItemService service = ItemService();

  var items = <ItemModel>[].obs;

  var loading = false.obs;

  @override
  void onInit() {
    getData();
    super.onInit();
  }

  Future<void> getData() async {

    loading.value = true;

    items.value = await service.getItems();

    loading.value = false;
  }

  Future<void> add(
      int categoryId,
      String name,
      int stock,
      double price,
      String description,
      ) async {

    await service.addItem(
      categoryId,
      name,
      stock,
      price,
      description,
    );

    getData();
  }

  Future<void> updateItem(
      int id,
      int categoryId,
      String name,
      int stock,
      double price,
      String description,
      ) async {

    await service.updateItem(
      id,
      categoryId,
      name,
      stock,
      price,
      description,
    );

    getData();
  }

  Future<void> delete(int id) async {

    await service.deleteItem(id);

    getData();
  }

}

import 'package:dio/dio.dart';

import '../models/item_model.dart';
import 'api_service.dart';

class ItemService {

  final ApiService api = ApiService();

  Future<List<ItemModel>> getItems() async {

    await api.setToken();

    Response response = await api.dio.get("/items");

    return (response.data as List)
        .map((e) => ItemModel.fromJson(e))
        .toList();
  }

  Future<void> addItem(
    int categoryId,
    String name,
    int stock,
    double price,
    String description,
  ) async {

    await api.setToken();

    await api.dio.post(
      "/items",
      data: {
        "category_id": categoryId,
        "name": name,
        "stock": stock,
        "price": price,
        "description": description,
      },
    );
  }

  Future<void> updateItem(
    int id,
    int categoryId,
    String name,
    int stock,
    double price,
    String description,
  ) async {

    await api.setToken();

    await api.dio.put(
      "/items/$id",
      data: {
        "category_id": categoryId,
        "name": name,
        "stock": stock,
        "price": price,
        "description": description,
      },
    );
  }

  Future<void> deleteItem(int id) async {

    await api.setToken();

    await api.dio.delete("/items/$id");
  }

}

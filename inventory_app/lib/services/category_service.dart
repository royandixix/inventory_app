import 'package:dio/dio.dart';
import '../models/category_model.dart';
import 'api_service.dart';

class CategoryService {
  final ApiService api = ApiService();

  Future<List<CategoryModel>> getCategories() async {
    await api.setToken();

    Response response = await api.dio.get("/categories");

    return (response.data as List)
        .map((e) => CategoryModel.fromJson(e))
        .toList();
  }

  Future<void> addCategory(String name) async {
    await api.setToken();

    await api.dio.post(
      "/categories",
      data: {
        "name": name,
      },
    );
  }

  Future<void> updateCategory(
      int id,
      String name,
      ) async {
    await api.setToken();

    await api.dio.put(
      "/categories/$id",
      data: {
        "name": name,
      },
    );
  }

  Future<void> deleteCategory(int id) async {
    await api.setToken();

    await api.dio.delete("/categories/$id");
  }
}
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/category_controller.dart';

class CategoryPage extends StatelessWidget {
  CategoryPage({super.key});

  final CategoryController controller = Get.put(CategoryController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kategori"),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed("/add-category");
        },
        child: const Icon(Icons.add),
      ),
      body: Obx(() {
        if (controller.loading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.categories.isEmpty) {
          return const Center(
            child: Text("Belum ada kategori"),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.getData,
          child: ListView.builder(
            padding: const EdgeInsets.all(15),
            itemCount: controller.categories.length,
            itemBuilder: (context, index) {
              final item = controller.categories[index];

              return Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(item.id.toString()),
                  ),
                  title: Text(
                    item.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.edit,
                          color: Colors.blue,
                        ),
                        onPressed: () {
                          Get.toNamed(
                            "/edit-category",
                            arguments: item,
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.delete,
                          color: Colors.red,
                        ),
                        onPressed: () {
                          Get.defaultDialog(
                            title: "Hapus",
                            middleText:
                                "Yakin ingin menghapus kategori ini?",
                            textConfirm: "Ya",
                            textCancel: "Batal",
                            confirmTextColor: Colors.white,
                            onConfirm: () async {
                              Get.back();
                              await controller.delete(item.id);
                              Get.snackbar(
                                "Sukses",
                                "Kategori berhasil dihapus",
                                snackPosition: SnackPosition.BOTTOM,
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/category_controller.dart';
import '../../models/category_model.dart';

class EditCategoryPage extends StatelessWidget {
  EditCategoryPage({super.key});

  final controller = Get.find<CategoryController>();

  @override
  Widget build(BuildContext context) {
    final CategoryModel category = Get.arguments;

    final TextEditingController name =
        TextEditingController(text: category.name);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Kategori"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: name,
              decoration: const InputDecoration(
                labelText: "Nama Kategori",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text("UPDATE"),
                onPressed: () async {
                  await controller.updateCategory(
                    category.id,
                    name.text,
                  );

                  Get.back();

                  Get.snackbar(
                    "Sukses",
                    "Kategori berhasil diubah",
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/category_controller.dart';

class AddCategoryPage extends StatelessWidget {
  AddCategoryPage({super.key});

  final controller = Get.find<CategoryController>();

  final TextEditingController name = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Kategori"),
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
                child: const Text("SIMPAN"),
                onPressed: () async {
                  if (name.text.isEmpty) return;

                  await controller.add(name.text);

                  Get.back();

                  Get.snackbar(
                    "Sukses",
                    "Kategori berhasil ditambahkan",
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
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/item_controller.dart';
import '../../models/item_model.dart';

class EditItemPage extends StatelessWidget {
  EditItemPage({super.key});

  final ItemController controller = Get.find<ItemController>();

  @override
  Widget build(BuildContext context) {

    final ItemModel item = Get.arguments;

    final category = TextEditingController(
      text: item.categoryId.toString(),
    );

    final name = TextEditingController(
      text: item.name,
    );

    final stock = TextEditingController(
      text: item.stock.toString(),
    );

    final price = TextEditingController(
      text: item.price.toString(),
    );

    final description = TextEditingController(
      text: item.description ?? "",
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Barang"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [

            TextField(
              controller: category,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "ID Kategori",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: name,
              decoration: const InputDecoration(
                labelText: "Nama Barang",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: stock,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Stok",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: price,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Harga",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: description,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "Deskripsi",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {

                  await controller.updateItem(
                    item.id,
                    int.parse(category.text),
                    name.text,
                    int.parse(stock.text),
                    double.parse(price.text),
                    description.text,
                  );

                  Get.back();

                  Get.snackbar(
                    "Sukses",
                    "Barang berhasil diubah",
                  );
                },
                child: const Text("UPDATE"),
              ),
            )

          ],
        ),
      ),
    );
  }
}
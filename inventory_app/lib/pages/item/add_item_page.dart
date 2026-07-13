import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/item_controller.dart';

class AddItemPage extends StatelessWidget {
  AddItemPage({super.key});

  final ItemController controller = Get.find<ItemController>();

  final TextEditingController category = TextEditingController();
  final TextEditingController name = TextEditingController();
  final TextEditingController stock = TextEditingController();
  final TextEditingController price = TextEditingController();
  final TextEditingController description = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Barang"),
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

                  await controller.add(
                    int.parse(category.text),
                    name.text,
                    int.parse(stock.text),
                    double.parse(price.text),
                    description.text,
                  );

                  Get.back();

                  Get.snackbar(
                    "Sukses",
                    "Barang berhasil ditambahkan",
                  );
                },
                child: const Text("SIMPAN"),
              ),
            )

          ],
        ),
      ),
    );
  }
}
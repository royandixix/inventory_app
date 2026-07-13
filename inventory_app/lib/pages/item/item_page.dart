import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/item_controller.dart';
import '../../models/item_model.dart';

class ItemPage extends StatelessWidget {
  ItemPage({super.key});

  final ItemController controller = Get.put(ItemController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Barang"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed("/add-item");
        },
        child: const Icon(Icons.add),
      ),
      body: Obx(() {
        if (controller.loading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.items.isEmpty) {
          return const Center(
            child: Text(
              "Belum ada data barang",
              style: TextStyle(fontSize: 18),
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.getData,
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: controller.items.length,
            itemBuilder: (context, index) {
              ItemModel item = controller.items[index];

              return Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.inventory),
                  ),
                  title: Text(
                    item.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [

                      const SizedBox(height: 5),

                      Text(
                        "Kategori : ${item.categoryName}",
                      ),

                      Text(
                        "Stok : ${item.stock}",
                      ),

                      Text(
                        "Harga : Rp ${item.price.toStringAsFixed(0)}",
                      ),

                      Text(
                        "Deskripsi : ${item.description ?? '-'}",
                      ),

                    ],
                  ),
                  trailing: SizedBox(
                    width: 95,
                    child: Row(
                      children: [

                        IconButton(
                          icon: const Icon(
                            Icons.edit,
                            color: Colors.orange,
                          ),
                          onPressed: () {
                            Get.toNamed(
                              "/edit-item",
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
                              title: "Hapus Barang",
                              middleText:
                                  "Yakin ingin menghapus barang ini?",
                              textConfirm: "Ya",
                              textCancel: "Batal",
                              confirmTextColor:
                                  Colors.white,
                              onConfirm: () async {

                                await controller.delete(
                                  item.id,
                                );

                                Get.back();

                                Get.snackbar(
                                  "Berhasil",
                                  "Barang berhasil dihapus",
                                );
                              },
                            );

                          },
                        ),

                      ],
                    ),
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
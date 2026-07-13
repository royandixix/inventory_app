class ItemModel {
  final int id;
  final int categoryId;
  final String categoryName;
  final String name;
  final int stock;
  final double price;
  final String? description;

  ItemModel({
    required this.id,
    required this.categoryId,
    required this.categoryName,
    required this.name,
    required this.stock,
    required this.price,
    this.description,
  });

  factory ItemModel.fromJson(Map<String, dynamic> json) {
    return ItemModel(
      id: json["id"],
      categoryId: json["category_id"],
      categoryName: json["category"]["name"],
      name: json["name"],
      stock: json["stock"],
      price: double.parse(json["price"].toString()),
      description: json["description"],
    );
  }
}

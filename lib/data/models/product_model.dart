class ProductModel {
  final String id;
  final String name;
  final int price;

  final String categoryId; // ✅ référence catégorie
  final String vendor;
  final int stock;
  final String description;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.categoryId,
    required this.vendor,
    required this.stock,
    required this.description,
  });
}

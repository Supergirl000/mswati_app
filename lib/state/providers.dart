import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/product_model.dart';
import '../data/models/category_model.dart';
import '../data/sources/mock/mock_products.dart';
import '../data/sources/mock/mock_categories.dart';

final productsProvider = Provider<List<ProductModel>>((ref) => mockProducts);

final categoriesProvider = Provider<List<CategoryModel>>((ref) => mockCategories);

/// ✅ Catégorie sélectionnée (par défaut = Tout)
final selectedCategoryIdProvider = StateProvider<String>((ref) => 'cat_all');

/// ✅ Produits filtrés selon la catégorie choisie
final filteredProductsProvider = Provider<List<ProductModel>>((ref) {
  final products = ref.watch(productsProvider);
  final selectedId = ref.watch(selectedCategoryIdProvider);

  if (selectedId == 'cat_all') return products;
  return products.where((p) => p.categoryId == selectedId).toList();
});

/// (déjà existant chez toi)
final productByIdProvider = Provider.family<ProductModel?, String>((ref, id) {
  final products = ref.watch(productsProvider);
  try {
    return products.firstWhere((p) => p.id == id);
  } catch (_) {
    return null;
  }
});

import 'package:flutter/widgets.dart';

import '../../../../data/models/product_model.dart';
import '../../../../design_system/components/app_card.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/tokens/app_typography.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback? onTap;

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
  });

  String _categoryNameFromId(String id) {
    switch (id) {
      case 'cat_elec':
        return 'Électronique';
      case 'cat_fashion':
        return 'Mode';
      case 'cat_food':
        return 'Alimentation';
      case 'cat_home':
        return 'Maison';
      case 'cat_beauty':
        return 'Beauté';
      default:
        return 'Autre';
    }
  }

  @override
  Widget build(BuildContext context) {
    final categoryName = _categoryNameFromId(product.categoryId);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AppCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: const Color(0xFFEFF3FF),
              ),
              alignment: Alignment.center,
              child: const Text("🛍️", style: TextStyle(fontSize: 22)),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, style: AppTypography.body),
                  const SizedBox(height: 6),
                  Text(
                    "${product.price} BIF • $categoryName",
                    style: AppTypography.caption,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Vendeur: ${product.vendor} • Stock: ${product.stock}",
                    style: AppTypography.caption,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

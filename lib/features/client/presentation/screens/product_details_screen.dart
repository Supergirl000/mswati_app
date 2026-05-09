import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../design_system/components/app_appbar.dart';
import '../../../../design_system/components/app_button.dart';
import '../../../../design_system/components/app_card.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/tokens/app_typography.dart';
import '../../../../state/cart_provider.dart';
import '../../../../state/providers.dart';

class ProductDetailsScreen extends ConsumerWidget {
  final String productId;

  const ProductDetailsScreen({super.key, required this.productId});

  String _categoryNameFromId(String id) {
    // mapping simple (mock) — plus tard ça viendra des categoriesProvider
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
  Widget build(BuildContext context, WidgetRef ref) {
    final product = ref.watch(productByIdProvider(productId));

    if (product == null) {
      return SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: const [
            AppAppBar(title: 'Produit'),
            SizedBox(height: AppSpacing.md),
            AppCard(
              child: Text('Produit introuvable', style: AppTypography.body),
            ),
          ],
        ),
      );
    }

    final categoryName = _categoryNameFromId(product.categoryId);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          AppAppBar(title: product.name),
          const SizedBox(height: AppSpacing.md),

          // Image placeholder
          AppCard(
            child: Container(
              height: 180,
              alignment: Alignment.center,
              child: const Text('🖼️', style: TextStyle(fontSize: 44)),
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          // Infos
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${product.price} BIF', style: AppTypography.title),
                const SizedBox(height: 6),
                Text('$categoryName • Stock: ${product.stock}', style: AppTypography.caption),
                const SizedBox(height: 6),
                Text('Vendeur: ${product.vendor}', style: AppTypography.caption),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          // Description
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Description', style: AppTypography.body),
                const SizedBox(height: 8),
                Text(product.description, style: AppTypography.subtitle),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // Ajouter au panier
          AppButton(
            label: 'Ajouter au panier',
            onPressed: () async {
              ref.read(cartProvider.notifier).add(product);

              await showCupertinoDialog(
                context: context,
                builder: (_) => CupertinoAlertDialog(
                  title: const Text('Panier'),
                  content: Text('${product.name} ajouté au panier.'),
                  actions: [
                    CupertinoDialogAction(
                      child: const Text('OK'),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

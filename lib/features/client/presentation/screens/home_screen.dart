import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../design_system/components/app_appbar.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../state/providers.dart';
import '../widgets/product_card.dart';
import '../widgets/category_pill.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider);
    final selectedId = ref.watch(selectedCategoryIdProvider);
    final products = ref.watch(filteredProductsProvider);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          const AppAppBar(title: 'Produits'),
          const SizedBox(height: AppSpacing.md),

          // ✅ Catégories horizontal (style Alibaba)
          SizedBox(
            height: 46,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final c = categories[index];
                final isSelected = c.id == selectedId;

                return CategoryPill(
                  emoji: c.emoji,
                  label: c.name,
                  selected: isSelected,
                  onTap: () => ref.read(selectedCategoryIdProvider.notifier).state = c.id,
                );
              },
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          // ✅ Produits filtrés
          ...products.map(
            (p) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: ProductCard(
                product: p,
                onTap: () => context.go('/home/product/${p.id}'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

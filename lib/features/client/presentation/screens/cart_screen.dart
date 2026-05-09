import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../design_system/components/app_appbar.dart';
import '../../../../design_system/components/app_button.dart';
import '../../../../design_system/components/app_card.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/tokens/app_typography.dart';
import '../../../../state/cart_provider.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final controller = ref.read(cartProvider.notifier);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          const AppAppBar(title: 'Panier'),
          const SizedBox(height: AppSpacing.md),

          if (cart.items.isEmpty)
            const AppCard(
              child: Text('Votre panier est vide.', style: AppTypography.body),
            )
          else
            ...cart.items.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: AppCard(
                  child: Row(
                    children: [
                      // Mini "image" placeholder
                      Container(
                        width: 52,
                        height: 52,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: const Color(0xFFEFF3FF),
                        ),
                        child: const Text('🛍️', style: TextStyle(fontSize: 20)),
                      ),
                      const SizedBox(width: AppSpacing.md),

                      // Infos produit
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.product.name, style: AppTypography.body),
                            const SizedBox(height: 6),
                            Text(
                              '${item.product.price} BIF • x${item.qty}',
                              style: AppTypography.caption,
                            ),
                          ],
                        ),
                      ),

                      // Boutons quantité (- / +)
                      Row(
                        children: [
                          _QtyButton(
                            label: '−',
                            onTap: () => controller.decrement(item.product.id),
                          ),
                          const SizedBox(width: 10),
                          Text('${item.qty}', style: AppTypography.body),
                          const SizedBox(width: 10),
                          _QtyButton(
                            label: '+',
                            onTap: () => controller.increment(item.product.id),
                          ),
                        ],
                      ),

                      const SizedBox(width: 10),

                      // Supprimer l'article
                      GestureDetector(
                        onTap: () => controller.remove(item.product.id),
                        child: const Text('✖️'),
                      ),
                    ],
                  ),
                ),
              );
            }),

          if (cart.items.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),

            // Total
            AppCard(
              child: Row(
                children: [
                  const Expanded(
                    child: Text('Total', style: AppTypography.body),
                  ),
                  Text('${cart.totalAmount} BIF', style: AppTypography.title),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // ✅ Bouton "Commander" => va vers Checkout
            AppButton(
              label: 'Commander',
              onPressed: () => context.go('/cart/checkout'),
            ),

            const SizedBox(height: AppSpacing.sm),

            // Vider le panier
            GestureDetector(
              onTap: controller.clear,
              child: const Center(
                child: Text(
                  'Vider le panier',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _QtyButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 32,
        height: 32,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          color: const Color(0xFFFFFFFF),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
      ),
    );
  }
}

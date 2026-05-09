import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../design_system/components/app_appbar.dart';
import '../../../../design_system/components/app_button.dart';
import '../../../../design_system/components/app_card.dart';
import '../../../../design_system/components/app_input.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/tokens/app_typography.dart';
import '../../../../state/cart_provider.dart';
import '../../../../state/orders_provider.dart';
import '../../../../data/models/order_model.dart';
import '../../../../data/models/order_item_model.dart';

class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key});

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  // ✅ Adresse
  final communeCtrl = TextEditingController();
  final zoneCtrl = TextEditingController();
  final detailsCtrl = TextEditingController();

  // ✅ Paiement (COD ou Lumicash)
  PaymentMethod method = PaymentMethod.cod;

  // ✅ Lumicash: référence (mock)
  final lumicashRefCtrl = TextEditingController();

  @override
  void dispose() {
    communeCtrl.dispose();
    zoneCtrl.dispose();
    detailsCtrl.dispose();
    lumicashRefCtrl.dispose();
    super.dispose();
  }

  bool _isValid() {
    if (communeCtrl.text.trim().isEmpty) return false;
    if (zoneCtrl.text.trim().isEmpty) return false;

    // Si Lumicash choisi, on demande une référence (mock)
    if (method == PaymentMethod.lumicash &&
        lumicashRefCtrl.text.trim().isEmpty) {
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final cart = ref.watch(cartProvider);
    final cartCtrl = ref.read(cartProvider.notifier);

    // ✅ Si panier vide : écran simple (pas de return dans children[])
    if (cart.items.isEmpty) {
      return SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            const AppAppBar(title: 'Checkout'),
            const SizedBox(height: AppSpacing.md),
            const AppCard(
              child: Text('Votre panier est vide.', style: AppTypography.body),
            ),
            const SizedBox(height: AppSpacing.md),
            AppButton(
              label: 'Retour au panier',
              onPressed: () => context.go('/cart'),
            ),
          ],
        ),
      );
    }

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          const AppAppBar(title: 'Checkout'),
          const SizedBox(height: AppSpacing.md),

          // ✅ Adresse
          const AppCard(
            child: Text('Adresse de livraison', style: AppTypography.body),
          ),
          const SizedBox(height: AppSpacing.sm),
          AppCard(
            child: Column(
              children: [
                AppInput(
                  label: 'Commune',
                  hint: 'ex: Muha, Mukaza, Ntahangwa...',
                  controller: communeCtrl,
                ),
                const SizedBox(height: AppSpacing.md),
                AppInput(
                  label: 'Zone / Quartier',
                  hint: 'ex: Kinindo, Kanyosha...',
                  controller: zoneCtrl,
                ),
                const SizedBox(height: AppSpacing.md),
                AppInput(
                  label: 'Détails (optionnel)',
                  hint: 'Avenue, numéro, repère…',
                  controller: detailsCtrl,
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          // ✅ Paiement
          const AppCard(
            child: Text('Paiement', style: AppTypography.body),
          ),
          const SizedBox(height: AppSpacing.sm),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _RadioRow(
                  label: 'Cash à la livraison (COD)',
                  selected: method == PaymentMethod.cod,
                  onTap: () => setState(() => method = PaymentMethod.cod),
                ),
                const SizedBox(height: AppSpacing.sm),
                _RadioRow(
                  label: 'Lumicash (déclaratif / mock)',
                  selected: method == PaymentMethod.lumicash,
                  onTap: () =>
                      setState(() => method = PaymentMethod.lumicash),
                ),

                // ✅ champ visible seulement si Lumicash choisi
                if (method == PaymentMethod.lumicash) ...[
                  const SizedBox(height: AppSpacing.md),
                  AppInput(
                    label: 'Référence Lumicash',
                    hint: 'ex: LMC123456 (simulation)',
                    controller: lumicashRefCtrl,
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          // ✅ Total
          AppCard(
            child: Row(
              children: [
                const Expanded(child: Text('Total', style: AppTypography.body)),
                Text('${cart.totalAmount} BIF', style: AppTypography.title),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // ✅ Confirmer => créer une commande mock
          AppButton(
            label: 'Confirmer la commande',
            onPressed: () async {
              if (!_isValid()) {
                showCupertinoDialog(
                  context: context,
                  builder: (_) => CupertinoAlertDialog(
                    title: const Text('Erreur'),
                    content: const Text(
                      'Veuillez remplir les champs obligatoires.',
                    ),
                    actions: [
                      CupertinoDialogAction(
                        child: const Text('OK'),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                );
                return;
              }

              // 1) Construire l'adresse
              final address = DeliveryAddress(
                commune: communeCtrl.text.trim(),
                zone: zoneCtrl.text.trim(),
                details: detailsCtrl.text.trim(),
              );

              // 2) PaymentStatus (mock)
              // COD => unpaid
              // Lumicash => declared (car on "déclare" une ref)
              final paymentStatus = method == PaymentMethod.cod
                  ? PaymentStatus.unpaid
                  : PaymentStatus.declared;

              // 3) Convertir les items du panier -> items commande
              final items = cart.items.map((i) {
                return OrderItemModel(
                  productId: i.product.id,
                  name: i.product.name,
                  price: i.product.price,
                  qty: i.qty,
                );
              }).toList();

              // 4) Créer un id mock
              final id = DateTime.now().millisecondsSinceEpoch.toString();

              // 5) Créer la commande
              final order = OrderModel(
                id: id,
                items: items,
                totalAmount: cart.totalAmount,
                address: address,
                paymentMethod: method,
                paymentStatus: paymentStatus,
                status: OrderStatus.pending,
                createdAt: DateTime.now(),
              );

              // 6) Sauver la commande dans Orders (mock state)
              ref.read(ordersProvider.notifier).addOrder(order);

              // 7) Vider le panier
              cartCtrl.clear();

              // 8) Résumé
              final payText = method == PaymentMethod.cod
                  ? 'COD (cash à la livraison)'
                  : 'Lumicash (déclaré: ${lumicashRefCtrl.text.trim()})';

              await showCupertinoDialog(
                context: context,
                builder: (_) => CupertinoAlertDialog(
                  title: const Text('Commande créée (mock)'),
                  content: Text(
                    'ID: ${order.id}\n'
                    'Adresse: ${order.address}\n'
                    'Paiement: $payText\n'
                    'Total: ${order.totalAmount} BIF',
                  ),
                  actions: [
                    CupertinoDialogAction(
                      child: const Text('OK'),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              );

              // 9) Aller voir les commandes
              context.go('/orders');
            },
          ),
        ],
      ),
    );
  }
}

class _RadioRow extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _RadioRow({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        children: [
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: const Color(0xFFCBD5E1), width: 2),
            ),
            child: Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                width: selected ? 10 : 0,
                height: selected ? 10 : 0,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  color: const Color(0xFF2F6FED),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(label, style: AppTypography.body)),
        ],
      ),
    );
  }
}

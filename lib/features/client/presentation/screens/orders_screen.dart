import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../design_system/components/app_appbar.dart';
import '../../../../design_system/components/app_card.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/tokens/app_typography.dart';
import '../../../../state/orders_provider.dart';
import '../../../../data/models/order_model.dart';

class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});

  String _statusText(OrderStatus s) {
    switch (s) {
      case OrderStatus.pending:
        return 'En attente';
      case OrderStatus.confirmed:
        return 'Confirmée';
      case OrderStatus.delivered:
        return 'Livrée';
      case OrderStatus.cancelled:
        return 'Annulée';
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(ordersListProvider);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          const AppAppBar(title: 'Mes commandes'),
          const SizedBox(height: AppSpacing.md),

          if (orders.isEmpty)
            const AppCard(
              child: Text('Aucune commande pour le moment.', style: AppTypography.body),
            )
          else
            ...orders.map((o) {
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Commande #${o.id}', style: AppTypography.body),
                      const SizedBox(height: 6),
                      Text('Statut: ${_statusText(o.status)}', style: AppTypography.caption),
                      const SizedBox(height: 6),
                      Text('Total: ${o.totalAmount} BIF', style: AppTypography.caption),
                      const SizedBox(height: 6),
                      Text('Adresse: ${o.address}', style: AppTypography.caption),
                      const SizedBox(height: 6),
                      Text(
                        'Articles: ${o.items.length}',
                        style: AppTypography.caption,
                      ),
                    ],
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}

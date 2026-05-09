import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../design_system/components/app_bottom_nav.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../state/cart_provider.dart';

class TabsShell extends ConsumerWidget {
  final StatefulNavigationShell navigationShell;

  const TabsShell({super.key, required this.navigationShell});

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final cartCount = cart.totalItems;

    return CupertinoPageScaffold(
      backgroundColor: AppColors.bg,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(child: navigationShell),
            SafeArea(
              top: false,
              child: AppBottomNav(
                currentIndex: navigationShell.currentIndex,
                onTap: _onTap,
                items: [
                  const AppBottomNavItem(label: 'Home', emoji: '🏪'),
                  AppBottomNavItem(label: 'Cart', emoji: '🛒', badgeCount: cartCount),
                  const AppBottomNavItem(label: 'Orders', emoji: '📦'),
                  const AppBottomNavItem(label: 'Profile', emoji: '👤'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

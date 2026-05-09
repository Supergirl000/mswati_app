import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/client/presentation/screens/product_details_screen.dart';
import '../../features/client/presentation/screens/checkout_screen.dart';

import 'route_names.dart';

import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';

import '../../features/client/presentation/screens/home_screen.dart';
import '../../features/client/presentation/screens/cart_screen.dart';
import '../../features/client/presentation/screens/orders_screen.dart';
import '../../features/client/presentation/screens/profile_screen.dart';
import '../../features/client/presentation/screens/tabs_shell.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: RouteNames.login,
    routes: [
      GoRoute(
        path: RouteNames.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RouteNames.register,
        builder: (context, state) => const RegisterScreen(),
      ),

      // Tabs shell
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return TabsShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
         routes: [
        GoRoute(
        path: RouteNames.home,
        builder: (context, state) => const HomeScreen(),
        routes: [
        // ✅ Route enfant => /home/product/:id
         GoRoute(
          path: 'product/:id',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return ProductDetailsScreen(productId: id);
               },
            ),
          ],
        ),
       ],
       ),

          StatefulShellBranch(
            routes: [
             GoRoute(
              path: RouteNames.cart,
               builder: (context, state) => const CartScreen(),
                routes: [
                 GoRoute(
                   path: 'checkout',
                     builder: (context, state) => const CheckoutScreen(),
                 ),
                ],
               ),
             ],
            ),

          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteNames.profile,
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

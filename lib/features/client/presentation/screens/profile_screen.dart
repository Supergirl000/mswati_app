import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../../design_system/components/app_appbar.dart';
import '../../../../design_system/components/app_button.dart';
import '../../../../design_system/components/app_card.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/tokens/app_typography.dart';
import '../../../../app/routes/route_names.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          const AppAppBar(title: 'Profil'),
          const SizedBox(height: AppSpacing.md),
          const AppCard(
            child: Text('User info UI bientôt', style: AppTypography.body),
          ),
          const SizedBox(height: AppSpacing.md),
          AppButton(
            label: 'Logout (mock)',
            onPressed: () => context.go(RouteNames.login),
          ),
        ],
      ),
    );
  }
}

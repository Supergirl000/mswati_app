import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../../design_system/components/app_appbar.dart';
import '../../../../design_system/components/app_button.dart';
import '../../../../design_system/components/app_card.dart';
import '../../../../design_system/components/app_input.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../app/routes/route_names.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final pass = TextEditingController();

  @override
  void dispose() {
    email.dispose();
    pass.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            const AppAppBar(title: 'Connexion'),
            const SizedBox(height: AppSpacing.md),
            AppCard(
              child: Column(
                children: [
                  AppInput(
                    label: 'Email',
                    hint: 'ex: user@gmail.com',
                    controller: email,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppInput(
                    label: 'Mot de passe',
                    hint: '••••••••',
                    controller: pass,
                    obscure: true,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  AppButton(
                    label: 'Se connecter',
                    onPressed: () {
                      // V1 UI-first: simulate login success
                      context.go(RouteNames.home);
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  GestureDetector(
                    onTap: () => context.go(RouteNames.register),
                    child: const Text(
                      "Créer un compte",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.underline,
                      ),
                    ),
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

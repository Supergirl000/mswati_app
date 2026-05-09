import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../../design_system/components/app_appbar.dart';
import '../../../../design_system/components/app_button.dart';
import '../../../../design_system/components/app_card.dart';
import '../../../../design_system/components/app_input.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../app/routes/route_names.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final name = TextEditingController();
  final email = TextEditingController();
  final pass = TextEditingController();

  @override
  void dispose() {
    name.dispose();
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
            const AppAppBar(title: 'Inscription'),
            const SizedBox(height: AppSpacing.md),
            AppCard(
              child: Column(
                children: [
                  AppInput(label: 'Nom', hint: 'Votre nom', controller: name),
                  const SizedBox(height: AppSpacing.md),
                  AppInput(label: 'Email', hint: 'ex: user@gmail.com', controller: email),
                  const SizedBox(height: AppSpacing.md),
                  AppInput(label: 'Mot de passe', hint: '••••••••', controller: pass, obscure: true),
                  const SizedBox(height: AppSpacing.lg),
                  AppButton(
                    label: 'Créer le compte',
                    onPressed: () => context.go(RouteNames.home),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  GestureDetector(
                    onTap: () => context.go(RouteNames.login),
                    child: const Text(
                      "J'ai déjà un compte",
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

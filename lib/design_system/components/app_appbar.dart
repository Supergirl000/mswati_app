import 'package:flutter/widgets.dart';
import '../tokens/app_spacing.dart';
import '../tokens/app_typography.dart';

class AppAppBar extends StatelessWidget {
  final String title;
  final Widget? trailing;

  const AppAppBar({
    super.key,
    required this.title,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.sm,
      ),
      child: Row(
        children: [
          Expanded(child: Text(title, style: AppTypography.title)),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

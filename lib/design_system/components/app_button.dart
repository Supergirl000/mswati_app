import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_spacing.dart';

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final disabled = onPressed == null || isLoading;

    return GestureDetector(
      onTap: disabled ? null : onPressed,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.md,
          horizontal: AppSpacing.lg,
        ),
        decoration: BoxDecoration(
          color: disabled ? AppColors.border : AppColors.primary,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: isLoading
           ? const CupertinoActivityIndicator()
          : Text(
           label,
           style: const TextStyle(
           color: Color(0xFFFFFFFF),
           fontWeight: FontWeight.w700,
           fontSize: 15,
             ),
          ),

      ),
    );
  }
}

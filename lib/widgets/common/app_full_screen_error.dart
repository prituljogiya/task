import 'package:flutter/material.dart';

import '../../core/app_constants.dart';
import '../../core/app_text_styles.dart';
import '../app_text.dart';

class AppFullScreenError extends StatelessWidget {
  const AppFullScreenError({
    super.key,
    required this.message,
    this.onRetry,
    this.icon,
    this.iconSize = 60,
    this.iconColor = AppColors.disabled,
    this.retryIcon = Icons.refresh_rounded,
  });

  final String message;
  final VoidCallback? onRetry;
  final IconData? icon;
  final double iconSize;
  final Color iconColor;
  final IconData retryIcon;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null)
              Icon(
                icon,
                size: iconSize,
                color: iconColor,
              ),
            if (icon != null) const SizedBox(height: AppSpacing.md),
            AppText(
              message,
              style: AppTextStyles.errorBody,
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) const SizedBox(height: AppSpacing.md),
            if (onRetry != null)
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: Icon(retryIcon),
                label: const AppText(AppStrings.retry),
              ),
          ],
        ),
      ),
    );
  }
}


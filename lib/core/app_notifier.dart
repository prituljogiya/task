import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app_constants.dart';

abstract final class AppNotifier {
  static void showError(String message) {
    _showSafeSnackbar(
      title: AppStrings.errorTitle,
      message: message,
      backgroundColor: AppColors.error,
    );
  }

  static void showErrorTop(String message) {
    // Backwards-compatible alias: the app standard is now "top" snackbars.
    showError(message);
  }

  static void showInfo(String title, String message) {
    _showSafeSnackbar(
      title: title,
      message: message,
      backgroundColor: AppColors.primary,
    );
  }

  static void _showSafeSnackbar({
    required String title,
    required String message,
    required Color backgroundColor,
    SnackPosition snackPosition = SnackPosition.TOP,
    EdgeInsets? margin,
  }) {
    // Toast-like positioning: close to the top edge with consistent side margins.
    const defaultTopMargin = EdgeInsets.fromLTRB(
      AppSpacing.md,
      AppSpacing.md,
      AppSpacing.md,
      AppSpacing.sm,
    );

    final theme = Get.theme;
    final titleStyle = (theme.textTheme.labelLarge ??
            const TextStyle(fontSize: 16, fontWeight: FontWeight.w600))
        .copyWith(color: AppColors.onPrimary);
    final messageStyle = (theme.textTheme.bodyMedium ??
            const TextStyle(fontSize: 14, fontWeight: FontWeight.w300))
        .copyWith(color: AppColors.onPrimary);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!Get.isSnackbarOpen) {
        Get.snackbar(
          title,
          message,
          titleText: Text(title, style: titleStyle),
          messageText: Text(message, style: messageStyle),
          snackPosition: snackPosition,
          backgroundColor: backgroundColor,
          margin: margin ?? defaultTopMargin,
          borderRadius: AppRadius.md,
          duration: const Duration(seconds: 3),
        );
      }
    });
  }
}

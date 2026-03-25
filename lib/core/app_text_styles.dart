import 'package:flutter/material.dart';

import 'app_constants.dart';

abstract final class AppTextStyles {
  static const TextStyle body = TextStyle(
    fontSize: 14,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  static const TextStyle inputText = TextStyle(
    fontSize: 15,
    color: AppColors.textPrimary,
  );

  static const TextStyle loginButtonText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.4,
  );

  static const TextStyle forgotPassword = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle errorBody = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 15,
  );

  static const TextStyle inlineError = TextStyle(
    color: AppColors.error,
    fontSize: 13,
  );

  static const TextStyle endOfList = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 13,
  );

  static const TextStyle appTextTitle = TextStyle(
    fontWeight: FontWeight.w700,
    fontSize: 14,
    color: AppColors.textPrimary,
  );

  static const TextStyle productDescription = TextStyle(
    fontSize: 12,
    color: AppColors.textSecondary,
    height: 1.4,
  );

  static const TextStyle productPrice = TextStyle(
    fontWeight: FontWeight.w700,
    fontSize: 14,
    color: AppColors.textPrimary,
  );

  static const TextStyle productDiscount = TextStyle(
    fontSize: 12,
    color: AppColors.primary,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle productCategory = TextStyle(
    fontSize: 11,
    color: AppColors.primary,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle productButton = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
  );
}

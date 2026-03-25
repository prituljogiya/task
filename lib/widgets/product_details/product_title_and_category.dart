import 'package:flutter/material.dart';

import '../../core/app_constants.dart';
import '../../core/app_text_styles.dart';
import '../app_text.dart';

class ProductTitleAndCategory extends StatelessWidget {
  const ProductTitleAndCategory({
    super.key,
    required this.title,
    required this.category,
  });

  final String title;
  final String category;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          title,
          style: AppTextStyles.appTextTitle.copyWith(fontSize: 22),
        ),
        const SizedBox(height: AppSpacing.sm),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm + 2,
            vertical: AppSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          child: AppText(
            category,
            style: AppTextStyles.productCategory,
          ),
        ),
      ],
    );
  }
}


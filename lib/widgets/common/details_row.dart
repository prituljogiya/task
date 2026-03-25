import 'package:flutter/material.dart';

import '../../core/app_constants.dart';
import '../../core/app_text_styles.dart';
import '../app_text.dart';

class DetailsRow extends StatelessWidget {
  const DetailsRow({
    super.key,
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: AppText(
              '$label:',
              style: AppTextStyles.productDiscount.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ),
          Expanded(child: AppText(value)),
        ],
      ),
    );
  }
}


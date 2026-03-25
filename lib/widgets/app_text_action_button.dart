import 'package:flutter/material.dart';

import '../core/app_constants.dart';
import '../core/app_text_styles.dart';
import 'app_text.dart';

class AppTextActionButton extends StatelessWidget {
  const AppTextActionButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.alignment = Alignment.centerRight,
    this.style = AppTextStyles.forgotPassword,
  });

  final String label;
  final VoidCallback onPressed;
  final Alignment alignment;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          foregroundColor: AppColors.primary,
        ),
        child: AppText(label, style: style),
      ),
    );
  }
}

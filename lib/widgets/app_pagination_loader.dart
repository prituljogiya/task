import 'package:flutter/material.dart';

import '../core/app_constants.dart';

class AppPaginationLoader extends StatelessWidget {
  const AppPaginationLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Center(
        child: CircularProgressIndicator(

          color: AppColors.primary,
          strokeWidth: 2.5,
        ),
      ),
    );
  }
}

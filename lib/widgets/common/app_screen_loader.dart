import 'package:flutter/material.dart';

import '../../core/app_constants.dart';

class AppScreenLoader extends StatelessWidget {
  const AppScreenLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
        color: AppColors.primary,
      ),
    );
  }
}


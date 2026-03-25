import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/app_constants.dart';

class AppSvgIllustration extends StatelessWidget {
  const AppSvgIllustration({
    super.key,
    required this.assetPath,
    this.height = 200,
  });

  final String assetPath;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedContainer(
        duration: AppDuration.normal,
        curve: Curves.easeInOut,
        height: height,
        child: SvgPicture.asset(
          assetPath,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

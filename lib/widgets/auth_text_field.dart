import 'package:flutter/material.dart';
import '../core/app_constants.dart';
import '../core/app_text_styles.dart';

class AuthTextField extends StatelessWidget {
  const AuthTextField({
    super.key,
    required this.hintText,
    required this.controller,
    required this.onChanged,
    this.keyboardType = TextInputType.text,
    this.errorText,
    this.obscureText = false,
    this.prefixIcon,
    this.prefixIconOnTap,
    this.suffixIcon,
    this.suffixIconOnTap,
    this.suffix,
    this.iconSize = 22,
    this.iconSplashRadius = 20,
    this.textInputAction = TextInputAction.next,
    this.onSubmitted,
  });

  final String hintText;
  final TextEditingController controller;
  final IconData? prefixIcon;
  final VoidCallback? prefixIconOnTap;
  final ValueChanged<String> onChanged;
  final TextInputType keyboardType;
  final String? errorText;
  final bool obscureText;
  final IconData? suffixIcon;
  final VoidCallback? suffixIconOnTap;
  final Widget? suffix;
  final double iconSize;
  final double iconSplashRadius;
  final TextInputAction textInputAction;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final String? displayError =
        (errorText?.isNotEmpty ?? false) ? errorText : null;

    return TextField(

      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      textInputAction: textInputAction,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      autocorrect: false,
      enableSuggestions: !obscureText,
      style: AppTextStyles.inputText,
      decoration: InputDecoration(
        hintText: hintText,
        errorText: displayError,
        prefixIcon: _buildPrefixIcon(displayError),
        suffixIcon: _buildSuffixIcon(displayError),
      ),
    );
  }

  Widget? _buildPrefixIcon(String? displayError) {
    if (prefixIcon == null) return null;
    final color =
        displayError != null ? AppColors.error : AppColors.textSecondary;

    if (prefixIconOnTap == null) {
      return Icon(prefixIcon, color: color, size: iconSize);
    }

    return IconButton(
      onPressed: prefixIconOnTap,
      splashRadius: iconSplashRadius,
      icon: Icon(prefixIcon, color: color, size: iconSize),
    );
  }

  Widget? _buildSuffixIcon(String? displayError) {
    if (suffix != null) return suffix;
    if (suffixIcon == null) return null;
    final color =
        displayError != null ? AppColors.error : AppColors.textSecondary;

    if (suffixIconOnTap == null) {
      return Icon(suffixIcon, color: color, size: iconSize);
    }

    return IconButton(
      onPressed: suffixIconOnTap,
      splashRadius: iconSplashRadius,
      icon: Icon(suffixIcon, color: color, size: iconSize),
    );
  }
}

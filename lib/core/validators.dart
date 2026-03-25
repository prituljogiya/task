import 'app_constants.dart';


abstract final class Validators {
  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return AppStrings.emailRequired;
    if (!AppRegex.email.hasMatch(v)) return AppStrings.emailInvalid;
    return null;
  }

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return AppStrings.passwordRequired;
    if (v.length < 8) return AppStrings.passwordMinLength;
    if (!AppRegex.upperCase.hasMatch(v)) return AppStrings.passwordUppercase;
    if (!AppRegex.lowerCase.hasMatch(v)) return AppStrings.passwordLowercase;
    if (!AppRegex.digit.hasMatch(v)) return AppStrings.passwordDigit;
    if (!AppRegex.special.hasMatch(v)) return AppStrings.passwordSpecial;
    return null;
  }

  static bool credentialsValid(String email, String password) =>
      Validators.email(email) == null && Validators.password(password) == null;
}

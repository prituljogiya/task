import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color primary = Color(0xFFEC1B3A);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF5F5F5);
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF757575);
  static const Color border = Color(0xFFDDDDDD);
  static const Color disabled = Color(0xFFBDBDBD);
  static const Color error = Color(0xFFB00020);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color disabledBackground = Color(0xFFBDBDBD);
  static const Color scrim = Color(0x33000000);
  static const Color shadow = Color(0x0F000000);
  static const Color warning = Color(0xFFFFC107);
  static const Color errorContainer = Color(0xFFFFEBEE);
  static const Color errorBorder = Color(0xFFEF9A9A);
  static const Color white = Color(0xFFFFFFFF);
}

abstract final class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}

abstract final class AppRadius {
  static const double sm = 6.0;
  static const double md = 10.0;
  static const double lg = 16.0;
  static const BorderRadius card =
      BorderRadius.all(Radius.circular(AppRadius.md));
  static const BorderRadius button =
      BorderRadius.all(Radius.circular(AppRadius.md));
}

abstract final class AppDuration {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 280);
  static const Duration slow = Duration(milliseconds: 450);
}

abstract final class AppStrings {
  static const String dash = '-';

  // Auth
  static const String login = 'Login';
  static const String logout = 'Logout';
  static const String username = 'UserName';
  static const String password = 'Password';
  static const String forgotPassword = 'Forgot Password?';
  static const String loginFailed = 'Login Failed';
  static const String invalidCredentials = 'Invalid email or password.';
  static const String errorTitle = 'Error';
  static const String usernameRequired = 'Username is required';
  static const String passwordMin4 = 'Password must be at least 4 characters';
  static const String sessionExpired = 'Session expired. Please login again.';
  static const String invalidProductId = 'Invalid product id.';

  // Validation
  static const String emailRequired = 'Email is required';
  static const String emailInvalid = 'Enter a valid email address';
  static const String passwordRequired = 'Password is required';
  static const String passwordMinLength =
      'Password must be at least 8 characters';
  static const String passwordUppercase =
      'Must contain at least 1 uppercase letter';
  static const String passwordLowercase =
      'Must contain at least 1 lowercase letter';
  static const String passwordDigit = 'Must contain at least 1 digit';
  static const String passwordSpecial =
      'Must contain at least 1 special character';

  // Home
  static const String products = 'Products';
  static const String productsDetails = 'Product Details';
  static const String userProfile = 'User Profile';
  static const String connected = 'Connected';
  static const String internetRestored = 'Internet restored.';

  // Product details
  static const String description = 'Description';
  static const String productInformation = 'Product Information';
  static const String category = 'Category';
  static const String brand = 'Brand';
  static const String sku = 'SKU';
  static const String stock = 'Stock';
  static const String availability = 'Availability';
  static const String shipping = 'Shipping';
  static const String warranty = 'Warranty';
  static const String returnPolicy = 'Return Policy';
  static const String price = 'Price';
  static const String discount = 'Discount';
  static const String rating = 'Rating';

  // Profile
  static const String gender = 'Gender';
  static const String email = 'Email';
  static const String age = 'Age';

  static const String addToCart = 'Add to Cart';
  static const String retry = 'Retry';
  static const String noInternet = 'No internet connection. Please try again.';
  static const String connectionTimeout =
      'Connection timed out. Please check your internet.';
  static const String serverError = 'Server error. Try again later.';
  static const String resourceNotFound = 'Resource not found.';
  static const String requestCancelled = 'Request cancelled.';
  static const String genericError = 'Something went wrong. Please try again.';
  static const String unexpectedResponse =
      'Unexpected response format from server.';
  static String seenAllProducts(int count) => "You've seen all $count products";
  static String percentOff(num value) => '$value% off';

  static String unexpectedStatusCode(int statusCode) =>
      'Unexpected error ($statusCode).';
}

abstract final class AppAssets {
  static const String loginIllustration = 'assets/img_login.svg';
}

abstract final class AppRegex {
  static final RegExp email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final RegExp upperCase = RegExp(r'[A-Z]');
  static final RegExp lowerCase = RegExp(r'[a-z]');
  static final RegExp digit = RegExp(r'[0-9]');
  static final RegExp special = RegExp(r'[!@#\$%^&*(),.?":{}|<>]');
}

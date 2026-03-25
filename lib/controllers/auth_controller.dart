import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/app_constants.dart';
import '../core/app_notifier.dart';
import '../core/app_routes.dart';
import '../models/login_model.dart';
import '../repositories/auth_repository.dart';
import '../services/session_service.dart';

class AuthController extends GetxController {
  AuthController({
    required AuthRepository authRepository,
    required SessionService sessionService,
  })  : _authRepository = authRepository,
        _sessionService = sessionService;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final AuthRepository _authRepository;
  final SessionService _sessionService;

  final RxString email = ''.obs;
  final RxString password = ''.obs;
  final RxString emailError = ''.obs;
  final RxString passwordError = ''.obs;
  final RxBool isPasswordVisible = false.obs;
  final RxBool isLoading = false.obs;
  final RxBool isFormValid = false.obs;
  Worker? _emailDebounceWorker;
  Worker? _passwordDebounceWorker;

  @override
  void onInit() {
    super.onInit();
    _emailDebounceWorker = debounce<String>(
      email,
      (_) => emailError.value = _validateUsername(email.value),
      time: const Duration(milliseconds: 400),
    );
    _passwordDebounceWorker = debounce<String>(
      password,
      (_) => passwordError.value = _validatePassword(password.value),
      time: const Duration(milliseconds: 400),
    );
    ever(email, (_) => _recomputeFormValid());
    ever(password, (_) => _recomputeFormValid());
  }

  @override
  void onClose() {
    _emailDebounceWorker?.dispose();
    _passwordDebounceWorker?.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void _recomputeFormValid() {
    isFormValid.value =
        _validateUsername(email.value).isEmpty &&
        _validatePassword(password.value).isEmpty;
  }

  void onEmailChanged(String value) {
    email.value = value.trim();
  }

  void onPasswordChanged(String value) {
    password.value = value;
  }

  void togglePasswordVisibility() =>
      isPasswordVisible.value = !isPasswordVisible.value;

  void onLoginPressed() {
    if (!isLoading.value) {
      login();
    }
  }

  void prefillDemoCredentials() {
    const demoEmail = 'emilys';
    const demoPassword = 'emilyspass';

    emailController.text = demoEmail;
    passwordController.text = demoPassword;
    email.value = demoEmail;
    password.value = demoPassword;

    emailError.value = '';
    passwordError.value = '';
    _recomputeFormValid();
  }



  Future<void> login() async {
    emailError.value = _validateUsername(email.value);
    passwordError.value = _validatePassword(password.value);

    if (emailError.value.isNotEmpty || passwordError.value.isNotEmpty) return;

    isLoading.value = true;
    try {
      final requestBody = <String, dynamic>{
        'username': email.value.trim(),
        'password': password.value,
      };
      final LoginModel responseModel = await _authRepository.login(requestBody);
      if ((responseModel.message ?? '').isNotEmpty ||
          (responseModel.accessToken ?? '').isEmpty) {
        final message = (responseModel.message ?? '').isNotEmpty
            ? responseModel.message!
            : AppStrings.invalidCredentials;
        final isUnauthorized =
            (responseModel.code ?? '') == '401' || message == AppStrings.invalidCredentials;

        if (isUnauthorized) {
          AppNotifier.showErrorTop(message);
        } else {
          AppNotifier.showError(message);
        }
        return;
      }

      await _sessionService.persistLogin(
        email: (responseModel.email ?? '').isNotEmpty
            ? responseModel.email!
            : (responseModel.username ?? email.value),
        accessToken: responseModel.accessToken ?? '',
      );
      Get.offAllNamed(AppRoutes.home);
    } catch (_) {
      AppNotifier.showError(AppStrings.genericError);
    } finally {
      isLoading.value = false;
    }
  }

  String _validateUsername(String value) {
    if (value.trim().isEmpty) return AppStrings.usernameRequired;
    return '';
  }

  String _validatePassword(String value) {
    if (value.isEmpty) return AppStrings.passwordRequired;
    if (value.length < 4) return AppStrings.passwordMin4;
    return '';
  }
}

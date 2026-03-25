import 'package:get/get.dart';

import '../core/app_constants.dart';
import '../core/app_notifier.dart';
import '../core/app_routes.dart';
import '../models/user_profile_model.dart';
import '../repositories/auth_repository.dart';
import '../services/session_service.dart';

class ProfileController extends GetxController {
  ProfileController({
    required AuthRepository authRepository,
    required SessionService sessionService,
  })  : _authRepository = authRepository,
        _sessionService = sessionService;

  final AuthRepository _authRepository;
  final SessionService _sessionService;

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final Rxn<UserProfileModel> profile = Rxn<UserProfileModel>();

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    if (isLoading.value) return;
    isLoading.value = true;
    errorMessage.value = '';

    final token = _sessionService.accessToken ?? '';
    if (token.isEmpty) {
      errorMessage.value = AppStrings.sessionExpired;
      AppNotifier.showError(errorMessage.value);
      isLoading.value = false;
      return;
    }
    final responseModel = await _authRepository.getProfile(token);
    if ((responseModel.message ?? '').isNotEmpty) {
      errorMessage.value = responseModel.message!;
      AppNotifier.showError(responseModel.message!);
      isLoading.value = false;
      return;
    }

    profile.value = responseModel;
    isLoading.value = false;
  }

  Future<void> logout() async {
    await _sessionService.clearSession();
    Get.offAllNamed(AppRoutes.login);
  }
}

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/profile_controller.dart';
import '../../core/app_constants.dart';
import '../../core/app_text_styles.dart';
import '../../widgets/app_primary_button.dart';
import '../../widgets/app_text.dart';
import '../../widgets/common/app_full_screen_error.dart';
import '../../widgets/common/app_screen_loader.dart';
import '../../widgets/common/section_card.dart';


class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: AppText(
          AppStrings.userProfile,
          style: AppTextStyles.appTextTitle
              .copyWith(color: AppColors.onPrimary, fontSize: 18),
        ),
        actions: [
          IconButton(
            onPressed: controller.logout,
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const AppScreenLoader();
          }

          if (controller.errorMessage.value.isNotEmpty ||
              controller.profile.value == null) {
            final message = controller.errorMessage.value.isNotEmpty
                ? controller.errorMessage.value
                : AppStrings.genericError;

            return AppFullScreenError(
              message: message,
              onRetry: controller.fetchProfile,
            );
          }

          final user = controller.profile.value!;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                // Account
                SectionCard(
                  title: AppStrings.userProfile,
                  child: Row(
                    children: [
                      ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: user.image ?? '',
                          width: 76,
                          height: 76,
                          fit: BoxFit.cover,
                          placeholder: (_, __) => const SizedBox(
                            width: 76,
                            height: 76,
                            child: Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                          errorWidget: (_, __, ___) => Container(
                            width: 76,
                            height: 76,
                            color: AppColors.background,
                            child: const Icon(
                              Icons.person_rounded,
                              color: AppColors.disabled,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                              '${user.firstName ?? ''} ${user.lastName ?? ''}'
                                  .trim(),
                              style: AppTextStyles.appTextTitle
                                  .copyWith(fontSize: 18),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            AppText(
                              user.email ?? AppStrings.dash,
                              style: AppTextStyles.productDescription,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                // Details
                SectionCard(
                  title: AppStrings.productInformation,
                  child: Column(
                    children: [
                      _ProfileInfoTile(
                        label: AppStrings.username,
                        value: user.username ?? AppStrings.dash,
                      ),
                      _ProfileInfoTile(
                        label: AppStrings.gender,
                        value: user.gender ?? AppStrings.dash,
                      ),
                      _ProfileInfoTile(
                        label: AppStrings.email,
                        value: user.email ?? AppStrings.dash,
                      ),
                      _ProfileInfoTile(
                        label: AppStrings.age,
                        value: user.age.toString(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                // Actions
                SectionCard(
                  title: AppStrings.logout,
                  child: AppPrimaryButton(
                    text: AppStrings.logout,
                    onPressed: controller.logout,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _ProfileInfoTile extends StatelessWidget {
  const _ProfileInfoTile({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          SizedBox(
            width: 90,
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

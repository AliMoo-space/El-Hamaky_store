import 'package:el_hamaky_store/core/design_system/colors/app_colors.dart';
import 'package:el_hamaky_store/core/design_system/spacing/app_radius.dart';
import 'package:el_hamaky_store/core/design_system/spacing/app_spacing.dart';
import 'package:el_hamaky_store/core/design_system/typography/app_text_styles.dart';
import 'package:el_hamaky_store/core/design_system/widgets/buttons/app_button.dart';
import 'package:el_hamaky_store/core/design_system/widgets/layout/app_card.dart';
import 'package:el_hamaky_store/core/design_system/widgets/text/app_text.dart';
import 'package:el_hamaky_store/features/home/domain/entities/package_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class PackageCard extends StatelessWidget {
  const PackageCard({
    super.key,
    required this.package,
    required this.formatPrice,
  });

  final PackageEntity package;
  final String formatPrice;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      borderRadius: AppRadius.radius24,
      backgroundColor: AppColors.surfaceLowest,
      padding: EdgeInsets.all(AppSpacing.space20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(package.name, style: AppTextStyles.titleLarge),
                    SizedBox(height: AppSpacing.space8.h),
                    AppText(
                      package.description?.isNotEmpty == true
                          ? package.description!
                          : 'وصف هذه الباقة غير متوفر حالياً.',
                      style: AppTextStyles.bodySmall,
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppSpacing.space12.w),
              _StatusBadge(isActive: package.isActive),
            ],
          ),
          SizedBox(height: AppSpacing.space20.h),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      'السعر',
                      style: AppTextStyles.labelSmall,
                      color: AppColors.textSecondary,
                    ),
                    SizedBox(height: AppSpacing.space4.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        AppText(
                          formatPrice,
                          style: AppTextStyles.headlineMedium,
                        ),
                        SizedBox(width: AppSpacing.space4.w),
                        Padding(
                          padding: EdgeInsets.only(bottom: AppSpacing.space4.h),
                          child: AppText(
                            'ج.م',
                            style: AppTextStyles.labelMedium,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              AppButton(
                text: 'شراء',
                onPressed: () {},
                backgroundColor: AppColors.primary,
                width: 100.w,
                leading: const Icon(
                  Icons.check_rounded,
                  size: 20,
                  color: AppColors.onPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.isActive});

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      backgroundColor: isActive
          ? AppColors.successContainer
          : AppColors.surfaceContainer,
      border: Border.all(color: AppColors.transparent),
      boxShadow: const <BoxShadow>[],
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space12,
        vertical: AppSpacing.space8,
      ),
      borderRadius: AppRadius.radiusFull,
      child: AppText(
        isActive ? 'فعالة' : 'غير فعالة',
        style: AppTextStyles.labelSmall,
        color: isActive
            ? AppColors.onSuccessContainer
            : AppColors.textSecondary,
      ),
    );
  }
}

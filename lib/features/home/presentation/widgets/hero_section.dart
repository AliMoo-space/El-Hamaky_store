import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:el_hamaky_store/core/design_system/colors/app_colors.dart';
import 'package:el_hamaky_store/core/design_system/spacing/app_radius.dart';
import 'package:el_hamaky_store/core/design_system/spacing/app_spacing.dart';
import 'package:el_hamaky_store/core/design_system/typography/app_text_styles.dart';
import 'package:el_hamaky_store/core/design_system/widgets/layout/app_card.dart';
import 'package:el_hamaky_store/core/design_system/widgets/text/app_text.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.selectedCompanyName,
    required this.companyCount,
    required this.packageCount,
    required this.activePackageCount,
  });

  final String selectedCompanyName;
  final int companyCount;
  final int packageCount;
  final int activePackageCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.radius32),
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [AppColors.primary, AppColors.primaryContainer],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: .16),
            blurRadius: 28,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -28,
            top: -36,
            child: Container(
              width: 120.w,
              height: 120.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.onPrimary.withValues(alpha: .10),
              ),
            ),
          ),
          Positioned(
            left: -18,
            bottom: -26,
            child: Container(
              width: 92.w,
              height: 92.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.onPrimary.withValues(alpha: .08),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(AppSpacing.space24),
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
                          AppText(
                            'مرحبًا بك',
                            style: AppTextStyles.labelLarge,
                            color: AppColors.onPrimary.withValues(alpha: .88),
                          ),
                          SizedBox(height: AppSpacing.space8.h),
                          AppText(
                            'استعرض الشركات والباقات بسرعة وبواجهة أكثر وضوحًا',
                            style: AppTextStyles.headlineSmall,
                            color: AppColors.onPrimary,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppSpacing.space20.h),
                AppCard(
                  width: double.infinity,
                  backgroundColor: AppColors.onPrimary.withValues(alpha: .12),
                  border: Border.all(color: AppColors.transparent),
                  boxShadow: const <BoxShadow>[],
                  padding: EdgeInsets.all(AppSpacing.space16),
                  borderRadius: AppRadius.radius24,
                  child: Column(
                    children: [
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: AppText(
                          'الشركة المحددة',
                          style: AppTextStyles.labelMedium,
                          color: AppColors.onPrimary.withValues(alpha: .82),
                        ),
                      ),
                      SizedBox(height: AppSpacing.space4.h),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: AppText(
                          selectedCompanyName,
                          style: AppTextStyles.titleLarge,
                          color: AppColors.onPrimary,
                        ),
                      ),
                      SizedBox(height: AppSpacing.space12.h),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: AppSpacing.space8,
                        runSpacing: AppSpacing.space8,
                        children: [
                          _HeroStatChip(
                            label: 'شركات',
                            value: companyCount.toString(),
                          ),
                          _HeroStatChip(
                            label: 'باقات',
                            value: packageCount.toString(),
                          ),
                          _HeroStatChip(
                            label: 'فعالة',
                            value: activePackageCount.toString(),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroStatChip extends StatelessWidget {
  const _HeroStatChip({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      backgroundColor: AppColors.onPrimary.withValues(alpha: .12),
      border: Border.all(color: AppColors.transparent),
      boxShadow: const <BoxShadow>[],
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space16,
        vertical: AppSpacing.space12,
      ),
      borderRadius: AppRadius.radius20,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            value,
            style: AppTextStyles.titleLarge,
            color: AppColors.onPrimary,
          ),
          SizedBox(height: AppSpacing.space2.h),
          AppText(
            label,
            style: AppTextStyles.labelSmall,
            color: AppColors.onPrimary.withValues(alpha: .82),
          ),
        ],
      ),
    );
  }
}

import 'package:el_hamaky_store/core/design_system/colors/app_colors.dart';
import 'package:el_hamaky_store/core/design_system/spacing/app_radius.dart';
import 'package:el_hamaky_store/core/design_system/spacing/app_spacing.dart';
import 'package:el_hamaky_store/core/design_system/typography/app_text_styles.dart';
import 'package:el_hamaky_store/core/design_system/widgets/buttons/app_button.dart';
import 'package:el_hamaky_store/core/design_system/widgets/layout/app_card.dart';
import 'package:el_hamaky_store/core/design_system/widgets/text/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class EmptyCompaniesState extends StatelessWidget {
  const EmptyCompaniesState({super.key, required this.onRefresh});

  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.space24),
        child: AppCard(
          borderRadius: AppRadius.radius24,
          backgroundColor: AppColors.surfaceLowest,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 72.w,
                height: 72.w,
                decoration: const BoxDecoration(
                  color: AppColors.primaryFixed,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.business_outlined,
                  color: AppColors.primary,
                  size: 36,
                ),
              ),
              SizedBox(height: AppSpacing.space16.h),
              AppText(
                'لا توجد شركات متاحة حالياً',
                style: AppTextStyles.titleLarge,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppSpacing.space8.h),
              AppText(
                'حدّث الصفحة عندما تصبح البيانات جاهزة أو تأكد من مصدر الشركات.',
                style: AppTextStyles.bodySmall,
                color: AppColors.textSecondary,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppSpacing.space20.h),
              AppButton(
                text: 'تحديث البيانات',
                onPressed: () {
                  onRefresh();
                },
                width: 180.w,
                height: 48,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

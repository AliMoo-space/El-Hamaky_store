import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:el_hamaky_store/core/design_system/colors/app_colors.dart';
import 'package:el_hamaky_store/core/design_system/spacing/app_radius.dart';
import 'package:el_hamaky_store/core/design_system/spacing/app_spacing.dart';
import 'package:el_hamaky_store/core/design_system/typography/app_text_styles.dart';
import 'package:el_hamaky_store/core/design_system/widgets/layout/app_card.dart';
import 'package:el_hamaky_store/core/design_system/widgets/media/app_assets.dart';
import 'package:el_hamaky_store/core/design_system/widgets/media/app_image.dart';
import 'package:el_hamaky_store/core/design_system/widgets/media/app_network_image.dart';
import 'package:el_hamaky_store/core/design_system/widgets/text/app_text.dart';
import 'package:el_hamaky_store/core/utils/color_helper.dart';
import 'package:el_hamaky_store/features/home/domain/entities/company_entity.dart';

class CompanyCardWidget extends StatelessWidget {
  const CompanyCardWidget({
    super.key,
    required this.company,
    this.onTap,
    required this.isSelected,
  });

  final CompanyEntity company;
  final VoidCallback? onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final companyColor =
        ColorHelper.fromHex(company.primaryColor ?? '') ?? AppColors.primary;

    final backgroundColor = isSelected
        ? companyColor.withValues(alpha: .01)
        : AppColors.surfaceLowest;

    final borderColor = isSelected ? companyColor : AppColors.outlineVariant;

    final titleColor = isSelected ? companyColor : AppColors.textPrimary;

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: AppSpacing.space8,
        horizontal: AppSpacing.space2,
      ),
      child: AnimatedScale(
        scale: isSelected ? 1.03 : 1,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        child: AppCard(
          onTap: onTap,
          width: 152.w,
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.space16,
            vertical: AppSpacing.space20,
          ),
          backgroundColor: backgroundColor,
          borderRadius: AppRadius.radius24,
          border: Border.all(color: borderColor, width: isSelected ? 1.5 : 1),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: companyColor.withValues(alpha: .18),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ]
              : const <BoxShadow>[],
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 72.w,
                height: 72.w,
                decoration: BoxDecoration(
                  color: isSelected
                      ? companyColor.withValues(alpha: .12)
                      : AppColors.surfaceLowest,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected
                        ? companyColor.withValues(alpha: .25)
                        : AppColors.outlineVariant,
                  ),
                ),

                child: ClipOval(
                  child: company.logoUrl != null && company.logoUrl!.isNotEmpty
                      ? AppNetworkImage(
                          imageUrl: company.logoUrl!,
                          width: 72,
                          height: 72,
                          fit: BoxFit.cover,
                          shape: BoxShape.circle,

                          backgroundColor: isSelected
                              ? companyColor.withValues(alpha: .12)
                              : AppColors.surfaceLowest,
                        )
                      : AppImage(
                          assetPath: AppAssets.appIcon,
                          width: 64.w,
                          height: 64.h,
                          fit: BoxFit.contain,
                        ),
                ),
              ),
              SizedBox(height: AppSpacing.space16.h),
              AppText(
                company.companyName,
                style: AppTextStyles.titleSmall.copyWith(
                  fontWeight: FontWeight.w700,
                  color: titleColor,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: AppSpacing.space8.h),
              AppText(
                company.isActive ? 'نشطة' : 'متوقفة',
                style: AppTextStyles.labelSmall,
                color: company.isActive
                    ? AppColors.success
                    : AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

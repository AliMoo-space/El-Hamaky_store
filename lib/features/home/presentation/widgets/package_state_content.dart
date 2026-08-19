import 'package:el_hamaky_store/core/design_system/colors/app_colors.dart';
import 'package:el_hamaky_store/core/design_system/spacing/app_radius.dart';
import 'package:el_hamaky_store/core/design_system/spacing/app_spacing.dart';
import 'package:el_hamaky_store/core/design_system/widgets/feedback/app_error_state.dart';
import 'package:el_hamaky_store/core/design_system/widgets/layout/app_card.dart';
import 'package:el_hamaky_store/features/home/domain/entities/package_entity.dart';
import 'package:el_hamaky_store/features/home/presentation/cubit/package_cubit.dart';
import 'package:el_hamaky_store/features/home/presentation/widgets/empty_packages_state.dart';
import 'package:el_hamaky_store/features/home/presentation/widgets/package_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class PackageStateContent extends StatelessWidget {
  const PackageStateContent({
    super.key,
    required this.packageState,
    required this.visiblePackages,
    required this.onRetryPackage,
    required this.onClearSearch,
    required this.onToggleFilter,
    required this.isFilterActive,
    required this.formatPrice,
  });

  final PackageState packageState;
  final List<PackageEntity> visiblePackages;
  final VoidCallback onRetryPackage;
  final VoidCallback? onClearSearch;
  final VoidCallback onToggleFilter;
  final bool isFilterActive;
  final String Function(num price) formatPrice;

  @override
  Widget build(BuildContext context) {
    if (packageState is PackageLoading || packageState is PackageInitial) {
      return const _PackageShimmerList();
    }

    if (packageState is PackageError) {
      final errorState = packageState as PackageError;
      return AppErrorState(
        message: errorState.message,
        onRetry: onRetryPackage,
        buttonText: 'إعادة التحميل',
      );
    }

    if (visiblePackages.isEmpty) {
      return EmptyPackagesState(
        onClearSearch: onClearSearch,
        onToggleFilter: onToggleFilter,
        isFilterActive: isFilterActive,
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: visiblePackages.length,
      separatorBuilder: (context, index) =>
          SizedBox(height: AppSpacing.space12.h),
      itemBuilder: (context, index) {
        return PackageCard(
          package: visiblePackages[index],
          formatPrice: formatPrice(visiblePackages[index].price),
        );
      },
    );
  }
}

class _PackageShimmerList extends StatelessWidget {
  const _PackageShimmerList();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 3,
      separatorBuilder: (context, index) =>
          SizedBox(height: AppSpacing.space12.h),
      itemBuilder: (context, index) => const _PackageShimmerCard(),
    );
  }
}

class _PackageShimmerCard extends StatelessWidget {
  const _PackageShimmerCard();

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      duration: const Duration(milliseconds: 1400),
      interval: const Duration(milliseconds: 120),
      color: AppColors.surfaceContainer,
      colorOpacity: 0.45,
      enabled: true,
      child: AppCard(
        padding: EdgeInsets.all(AppSpacing.space16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _ShimmerBox(width: 140, height: 20),
            SizedBox(height: AppSpacing.space12.h),
            const _ShimmerBox(width: double.infinity, height: 14),
            SizedBox(height: AppSpacing.space8.h),
            const _ShimmerBox(width: 180, height: 14),
            SizedBox(height: AppSpacing.space20.h),
            Row(
              children: [
                const _ShimmerBox(width: 90, height: 30),
                Spacer(),
                const _ShimmerBox(width: 70, height: 40),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ShimmerBox extends StatelessWidget {
  final double width;
  final double height;
  const _ShimmerBox({required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppRadius.radius12),
      ),
    );
  }
}

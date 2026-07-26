import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:supabase_test/core/design_system/colors/app_colors.dart';
import 'package:supabase_test/core/design_system/spacing/app_radius.dart';
import 'package:supabase_test/core/design_system/spacing/app_spacing.dart';
import 'package:supabase_test/core/design_system/typography/app_text_styles.dart';
import 'package:supabase_test/core/design_system/widgets/buttons/app_button.dart';
import 'package:supabase_test/core/design_system/widgets/feedback/app_error_state.dart';
import 'package:supabase_test/core/design_system/widgets/layout/app_card.dart';
import 'package:supabase_test/core/design_system/widgets/layout/app_section.dart';
import 'package:supabase_test/core/design_system/widgets/text/app_text.dart';
import 'package:supabase_test/features/home/domain/entities/package_entity.dart';
import 'package:supabase_test/features/home/presentation/cubit/company_cubit.dart';
import 'package:supabase_test/features/home/presentation/cubit/package_cubit.dart';
import 'package:supabase_test/features/home/presentation/widgets/company_card_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  bool _activeOnly = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _refreshCompanies() async {
    await context.read<CompanyCubit>().getCompanies(showLoading: false);
  }

  void _toggleActiveOnly() {
    setState(() {
      _activeOnly = !_activeOnly;
    });
  }

  void _clearSearch() {
    if (_searchController.text.isEmpty) {
      return;
    }

    setState(() {
      _searchController.clear();
    });
  }

  List<PackageEntity> _filterPackages(List<PackageEntity> packages) {
    final query = _searchController.text.trim().toLowerCase();

    return packages.where((package) {
      final matchesSearch =
          query.isEmpty ||
          package.name.toLowerCase().contains(query) ||
          (package.description?.toLowerCase().contains(query) ?? false);
      final matchesStatus = !_activeOnly || package.isActive;

      return matchesSearch && matchesStatus;
    }).toList();
  }

  String _formatPrice(num price) {
    final value = price.toDouble();
    if (value % 1 == 0) {
      return value.toStringAsFixed(0);
    }

    return value.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocConsumer<CompanyCubit, CompanyState>(
        listener: (context, state) {
          if (state is CompanyLoaded) {
            context.read<PackageCubit>().getPackages(
              companyId: state.selectedCompanyId,
            );
          }
        },
        builder: (context, state) {
          if (state is CompanyLoading || state is CompanyInitial) {
            return const _HomeLoadingState();
          }

          if (state is CompanyError) {
            return SafeArea(
              child: Center(
                child: AppErrorState(
                  message: state.message,
                  onRetry: _refreshCompanies,
                  buttonText: 'إعادة المحاولة',
                ),
              ),
            );
          }

          if (state is CompanyLoaded) {
            if (state.companies.isEmpty) {
              return SafeArea(
                child: _EmptyCompaniesState(onRefresh: _refreshCompanies),
              );
            }

            final selectedCompany = state.companies.firstWhere(
              (company) => company.id == state.selectedCompanyId,
              orElse: () => state.companies.first,
            );

            return BlocBuilder<PackageCubit, PackageState>(
              builder: (context, packageState) {
                final allPackages = packageState is PackageLoaded
                    ? packageState.packages
                    : const <PackageEntity>[];
                final visiblePackages = _filterPackages(allPackages);

                return RefreshIndicator(
                  color: AppColors.primary,
                  onRefresh: _refreshCompanies,
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics(),
                    ),
                    slivers: [
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          AppSpacing.space16,
                          AppSpacing.space16,
                          AppSpacing.space16,
                          AppSpacing.space12,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: _HeroSection(
                            selectedCompanyName: selectedCompany.companyName,
                            companyCount: state.companies.length,
                            packageCount: allPackages.length,
                            activePackageCount: allPackages.where((package) {
                              return package.isActive;
                            }).length,
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          AppSpacing.space16,
                          AppSpacing.space8,
                          AppSpacing.space16,
                          AppSpacing.space12,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: AppSection(
                            title: 'الشركات',
                            subtitle: 'اختر الشركة التي تريد استعراض باقاتها',
                            trailing: AppText(
                              '${state.companies.length} شركات',
                              style: AppTextStyles.labelMedium,
                              color: AppColors.textSecondary,
                            ),
                            child: SizedBox(
                              height: 200.h,
                              child: ListView.separated(
                                padding: EdgeInsets.zero,
                                scrollDirection: Axis.horizontal,
                                itemCount: state.companies.length,
                                separatorBuilder: (context, index) =>
                                    SizedBox(width: AppSpacing.space12.w),
                                itemBuilder: (context, index) {
                                  final company = state.companies[index];
                                  return CompanyCardWidget(
                                    company: company,
                                    isSelected:
                                        state.selectedCompanyId == company.id,
                                    onTap: () {
                                      context
                                          .read<CompanyCubit>()
                                          .selectCompany(company.id);
                                    },
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          AppSpacing.space16,
                          AppSpacing.space8,
                          AppSpacing.space16,
                          AppSpacing.space12,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: AppSection(
                            title: 'الباقات المتاحة',
                            subtitle:
                                'الباقات التي تظهر هنا تخص الشركة المحددة فقط',
                            trailing: AppText(
                              '${visiblePackages.length} نتيجة',
                              style: AppTextStyles.labelMedium,
                              color: AppColors.textSecondary,
                            ),
                            child: const SizedBox.shrink(),
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          AppSpacing.space16,
                          AppSpacing.space4,
                          AppSpacing.space16,
                          AppSpacing.space24,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: _PackageStateContent(
                            packageState: packageState,
                            visiblePackages: visiblePackages,
                            onRetryPackage: () {
                              final companyState = context
                                  .read<CompanyCubit>()
                                  .state;
                              if (companyState is CompanyLoaded) {
                                context.read<PackageCubit>().getPackages(
                                  companyId: companyState.selectedCompanyId,
                                );
                              }
                            },
                            onClearSearch: _searchController.text.isEmpty
                                ? null
                                : _clearSearch,
                            onToggleFilter: _toggleActiveOnly,
                            isFilterActive: _activeOnly,
                            formatPrice: _formatPrice,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({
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
                    // crossAxisAlignment: CrossAxisAlignment.start,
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

class _PackageCard extends StatelessWidget {
  const _PackageCard({required this.package, required this.formatPrice});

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
                text: 'اختيار',
                onPressed: () {},
                width: 118.w,
                height: 48,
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

class _EmptyPackagesState extends StatelessWidget {
  const _EmptyPackagesState({
    required this.onClearSearch,
    required this.onToggleFilter,
    required this.isFilterActive,
  });

  final VoidCallback? onClearSearch;
  final VoidCallback onToggleFilter;
  final bool isFilterActive;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      borderRadius: AppRadius.radius24,
      backgroundColor: AppColors.surfaceLowest,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72.w,
            height: 72.w,
            decoration: BoxDecoration(
              color: AppColors.primaryFixed,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Icon(
              Icons.search_off_rounded,
              color: AppColors.primary,
              size: 36,
            ),
          ),
          SizedBox(height: AppSpacing.space16.h),
          AppText(
            'لا توجد نتائج مطابقة',
            style: AppTextStyles.titleLarge,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSpacing.space8.h),
          AppText(
            'جرّب تعديل البحث أو إلغاء فلتر الباقات الفعالة للحصول على نتائج أوسع.',
            style: AppTextStyles.bodySmall,
            color: AppColors.textSecondary,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSpacing.space20.h),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  text: isFilterActive ? 'عرض الكل' : 'فلتر الباقات الفعالة',
                  onPressed: onToggleFilter,
                  variant: AppButtonVariant.secondary,
                  height: 48,
                ),
              ),
              if (onClearSearch != null) ...[
                SizedBox(width: AppSpacing.space12.w),
                Expanded(
                  child: AppButton(
                    text: 'مسح البحث',
                    onPressed: onClearSearch,
                    variant: AppButtonVariant.outlined,
                    height: 48,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptyCompaniesState extends StatelessWidget {
  const _EmptyCompaniesState({required this.onRefresh});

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

class _PackageStateContent extends StatelessWidget {
  const _PackageStateContent({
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
      return const _PackageSkeletonList();
    }

    if (packageState is PackageError) {
      return AppErrorState(
        message: (packageState as PackageError).message,
        onRetry: onRetryPackage,
        buttonText: 'إعادة التحميل',
      );
    }

    if (visiblePackages.isEmpty) {
      return _EmptyPackagesState(
        onClearSearch: onClearSearch,
        onToggleFilter: onToggleFilter,
        isFilterActive: isFilterActive,
      );
    }

    return Column(
      children: [
        for (var index = 0; index < visiblePackages.length; index++) ...[
          _PackageCard(
            package: visiblePackages[index],
            formatPrice: formatPrice(visiblePackages[index].price),
          ),
          if (index != visiblePackages.length - 1)
            SizedBox(height: AppSpacing.space12.h),
        ],
      ],
    );
  }
}

class _PackageSkeletonList extends StatelessWidget {
  const _PackageSkeletonList();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        _PackageSkeletonCard(),
        SizedBox(height: AppSpacing.space12),
        _PackageSkeletonCard(),
        SizedBox(height: AppSpacing.space12),
        _PackageSkeletonCard(),
      ],
    );
  }
}

class _PackageSkeletonCard extends StatefulWidget {
  const _PackageSkeletonCard();

  @override
  State<_PackageSkeletonCard> createState() => _PackageSkeletonCardState();
}

class _PackageSkeletonCardState extends State<_PackageSkeletonCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final opacity = 0.55 + (_controller.value * 0.35);

        return Opacity(opacity: opacity, child: child);
      },
      child: AppCard(
        borderRadius: AppRadius.radius24,
        backgroundColor: AppColors.surfaceLowest,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SkeletonLine(widthFactor: .56, height: 20),
            SizedBox(height: AppSpacing.space12.h),
            _SkeletonLine(widthFactor: .88, height: 14),
            SizedBox(height: AppSpacing.space8.h),
            _SkeletonLine(widthFactor: .68, height: 14),
            SizedBox(height: AppSpacing.space20.h),
            Row(
              children: [
                SizedBox(
                  width: 0.34.sw,
                  child: _SkeletonLine(widthFactor: 1, height: 32),
                ),
                const Spacer(),
                SizedBox(
                  width: 0.28.sw,
                  child: _SkeletonLine(widthFactor: 1, height: 44),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SkeletonLine extends StatelessWidget {
  const _SkeletonLine({required this.widthFactor, required this.height});

  final double widthFactor;
  final double height;

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppRadius.radiusFull),
        ),
      ),
    );
  }
}

class _HomeLoadingState extends StatelessWidget {
  const _HomeLoadingState();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        padding: EdgeInsets.all(AppSpacing.space16),
        children: const [
          _LoadingHeroSkeleton(),
          SizedBox(height: AppSpacing.space16),
          _SectionSkeleton(),
          SizedBox(height: AppSpacing.space16),
          _SectionSkeleton(),
          SizedBox(height: AppSpacing.space16),
          _PackageSkeletonList(),
        ],
      ),
    );
  }
}

class _LoadingHeroSkeleton extends StatelessWidget {
  const _LoadingHeroSkeleton();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      borderRadius: AppRadius.radius32,
      backgroundColor: AppColors.primaryFixed,
      boxShadow: const <BoxShadow>[],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SkeletonLine(widthFactor: .32, height: 18),
          SizedBox(height: AppSpacing.space12.h),
          _SkeletonLine(widthFactor: .84, height: 26),
          SizedBox(height: AppSpacing.space8.h),
          _SkeletonLine(widthFactor: .72, height: 18),
          SizedBox(height: AppSpacing.space20.h),
          Row(
            children: const [
              Expanded(child: _MiniStatSkeleton()),
              SizedBox(width: AppSpacing.space8),
              Expanded(child: _MiniStatSkeleton()),
              SizedBox(width: AppSpacing.space8),
              Expanded(child: _MiniStatSkeleton()),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniStatSkeleton extends StatelessWidget {
  const _MiniStatSkeleton();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      backgroundColor: AppColors.surfaceLowest,
      boxShadow: const <BoxShadow>[],
      borderRadius: AppRadius.radius20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SkeletonLine(widthFactor: .44, height: 18),
          SizedBox(height: AppSpacing.space8.h),
          _SkeletonLine(widthFactor: .68, height: 12),
        ],
      ),
    );
  }
}

class _SectionSkeleton extends StatelessWidget {
  const _SectionSkeleton();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      backgroundColor: AppColors.surfaceLowest,
      borderRadius: AppRadius.radius24,
      boxShadow: const <BoxShadow>[],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SkeletonLine(widthFactor: .42, height: 18),
          SizedBox(height: AppSpacing.space8.h),
          _SkeletonLine(widthFactor: .62, height: 14),
          SizedBox(height: AppSpacing.space16.h),
          SizedBox(
            height: 156.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.zero,
              itemCount: 3,
              separatorBuilder: (context, index) =>
                  SizedBox(width: AppSpacing.space12.w),
              itemBuilder: (context, index) => const _HorizontalCardSkeleton(),
            ),
          ),
        ],
      ),
    );
  }
}

class _HorizontalCardSkeleton extends StatelessWidget {
  const _HorizontalCardSkeleton();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      width: 144.w,
      backgroundColor: AppColors.surfaceContainer,
      boxShadow: const <BoxShadow>[],
      borderRadius: AppRadius.radius24,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 60.w,
            height: 60.w,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surfaceLowest,
            ),
          ),
          SizedBox(height: AppSpacing.space16.h),
          _SkeletonLine(widthFactor: .72, height: 14),
          SizedBox(height: AppSpacing.space8.h),
          _SkeletonLine(widthFactor: .42, height: 10),
        ],
      ),
    );
  }
}

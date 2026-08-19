import 'package:el_hamaky_store/core/design_system/widgets/feedback/app_loader.dart';
import 'package:el_hamaky_store/features/home/presentation/widgets/empty_companies_state.dart';
import 'package:el_hamaky_store/features/home/presentation/widgets/package_state_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:el_hamaky_store/core/design_system/colors/app_colors.dart';
import 'package:el_hamaky_store/core/design_system/spacing/app_spacing.dart';
import 'package:el_hamaky_store/core/design_system/typography/app_text_styles.dart';
import 'package:el_hamaky_store/core/design_system/widgets/feedback/app_error_state.dart';
import 'package:el_hamaky_store/core/design_system/widgets/layout/app_section.dart';
import 'package:el_hamaky_store/core/design_system/widgets/text/app_text.dart';
import 'package:el_hamaky_store/features/home/domain/entities/package_entity.dart';
import 'package:el_hamaky_store/features/home/presentation/cubit/company_cubit.dart';
import 'package:el_hamaky_store/features/home/presentation/cubit/package_cubit.dart';
import 'package:el_hamaky_store/features/home/presentation/widgets/company_card_widget.dart';
import 'package:el_hamaky_store/features/home/presentation/widgets/hero_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  bool _activeOnly = false;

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
            return const AppFullScreenLoader(message: 'جارٍ تحميل الشركات...');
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
                child: EmptyCompaniesState(onRefresh: _refreshCompanies),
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
                          AppSpacing.space16.h,
                          AppSpacing.space16.h,
                          AppSpacing.space16.h,
                          AppSpacing.space12.h,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: HeroSection(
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
                          child: PackageStateContent(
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





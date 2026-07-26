part of 'company_cubit.dart';

sealed class CompanyState extends Equatable {
  const CompanyState();

  @override
  List<Object> get props => [];
}

final class CompanyInitial extends CompanyState {}

final class CompanyLoading extends CompanyState {}

final class CompanyLoaded extends CompanyState {
  final List<CompanyEntity> companies;
  final String selectedCompanyId;

  const CompanyLoaded({
    required this.companies,
    required this.selectedCompanyId,
  });

  @override
  List<Object> get props => [companies, selectedCompanyId];
}

final class CompanyError extends CompanyState {
  final String message;

  const CompanyError({required this.message});

  @override
  List<Object> get props => [message];
}

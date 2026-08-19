import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:el_hamaky_store/features/home/domain/entities/company_entity.dart';
import 'package:el_hamaky_store/features/home/domain/usecases/get_company_use_case.dart';

part 'company_state.dart';

class CompanyCubit extends Cubit<CompanyState> {
  final GetCompanyUseCase getCompanyUseCase;
  CompanyCubit({required this.getCompanyUseCase}) : super(CompanyInitial());

  Future<void> getCompanies({bool showLoading = true}) async {
    debugPrint('getCompanies called');
    if (showLoading && state is! CompanyLoaded) {
      emit(CompanyLoading());
    }
    final result = await getCompanyUseCase();
    result.fold(
      (error) {
        emit(CompanyError(message: error.message));
        debugPrint('Error: ${error.message}');
      },
      (companies) {
        debugPrint('Companies: ${companies.length}');
        emit(
          CompanyLoaded(
            companies: companies,
            selectedCompanyId: companies.isNotEmpty ? companies.first.id : '',
          ),
        );
      },
    );
  }

  void selectCompany(String id) {
    if (state is CompanyLoaded) {
      final currentState = state as CompanyLoaded;

      if (currentState.selectedCompanyId == id) return;
      emit(
        CompanyLoaded(companies: currentState.companies, selectedCompanyId: id),
      );
    }
  }
}

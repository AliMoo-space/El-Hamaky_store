import 'package:dartz/dartz.dart';
import 'package:el_hamaky_store/core/errors/failure.dart';
import 'package:el_hamaky_store/features/home/domain/entities/company_entity.dart';
import 'package:el_hamaky_store/features/home/domain/repo/company_repo.dart';

class GetCompanyUseCase {
  final CompanyRepo companyRepo;

  GetCompanyUseCase({required this.companyRepo});
  Future<Either<Failure, List<CompanyEntity>>> call() {
    return companyRepo.getCompanies();
  }
}

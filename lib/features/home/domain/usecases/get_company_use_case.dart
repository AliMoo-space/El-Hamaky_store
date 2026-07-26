import 'package:dartz/dartz.dart';
import 'package:supabase_test/core/errors/failure.dart';
import 'package:supabase_test/features/home/domain/entities/company_entity.dart';
import 'package:supabase_test/features/home/domain/repo/company_repo.dart';

class GetCompanyUseCase {
  final CompanyRepo companyRepo;

  GetCompanyUseCase({required this.companyRepo});
  Future<Either<Failure, List<CompanyEntity>>> call() {
    return companyRepo.getCompanies();
  }
}

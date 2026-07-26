import 'package:dartz/dartz.dart';
import 'package:supabase_test/core/errors/failure.dart';
import 'package:supabase_test/features/home/domain/entities/company_entity.dart';

abstract class CompanyRepo {
  Future<Either<Failure, List<CompanyEntity>>> getCompanies();
}

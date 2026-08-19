import 'package:dartz/dartz.dart';
import 'package:el_hamaky_store/core/errors/failure.dart';
import 'package:el_hamaky_store/features/home/domain/entities/company_entity.dart';

abstract class CompanyRepo {
  Future<Either<Failure, List<CompanyEntity>>> getCompanies();
}

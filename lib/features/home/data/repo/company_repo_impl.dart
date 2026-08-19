import 'package:dartz/dartz.dart';
import 'package:el_hamaky_store/core/errors/exception.dart';
import 'package:el_hamaky_store/core/errors/failure.dart';
import 'package:el_hamaky_store/features/home/data/datasource/company_remote_data_source.dart';
import 'package:el_hamaky_store/features/home/domain/entities/company_entity.dart';
import 'package:el_hamaky_store/features/home/domain/repo/company_repo.dart';

class CompanyRepoImpl implements CompanyRepo {
  final CompanyRemoteDataSource remoteDataSource;

  CompanyRepoImpl({required this.remoteDataSource});
  @override
  Future<Either<Failure, List<CompanyEntity>>> getCompanies() async {
    try {
      final companies = await remoteDataSource.getCompanies();
      return Right(companies.map<CompanyEntity>((company) => company).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}

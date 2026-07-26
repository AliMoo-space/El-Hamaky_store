import 'package:dartz/dartz.dart';
import 'package:supabase_test/core/errors/exception.dart';
import 'package:supabase_test/core/errors/failure.dart';
import 'package:supabase_test/features/home/data/datasource/package_remote_data_source.dart';
import 'package:supabase_test/features/home/domain/entities/package_entity.dart';
import 'package:supabase_test/features/home/domain/repo/package_repo.dart';

class PackageRepoImpl implements PackageRepo {
  final PackageRemoteDataSource packageRemoteDataSource;

  PackageRepoImpl({required this.packageRemoteDataSource});
  @override
  Future<Either<Failure, List<PackageEntity>>> getPackges({
    required String companyId,
  }) async {
    try {
      final packages = await packageRemoteDataSource.getPackages(
        companyId: companyId,
      );
      return Right(packages);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}

import 'package:dartz/dartz.dart';
import 'package:supabase_test/core/errors/failure.dart';
import 'package:supabase_test/features/home/domain/entities/package_entity.dart';
import 'package:supabase_test/features/home/domain/repo/package_repo.dart';

class GetPackageUseCase {
  final PackageRepo packageRepo;

  GetPackageUseCase({required this.packageRepo});
  Future<Either<Failure, List<PackageEntity>>> call({
    required String companyId,
  }) {
    return packageRepo.getPackges(companyId: companyId);
  }
}

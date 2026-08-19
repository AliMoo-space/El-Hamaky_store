import 'package:dartz/dartz.dart';
import 'package:el_hamaky_store/core/errors/failure.dart';
import 'package:el_hamaky_store/features/home/domain/entities/package_entity.dart';
import 'package:el_hamaky_store/features/home/domain/repo/package_repo.dart';

class GetPackageUseCase {
  final PackageRepo packageRepo;

  GetPackageUseCase({required this.packageRepo});
  Future<Either<Failure, List<PackageEntity>>> call({
    required String companyId,
  }) {
    return packageRepo.getPackges(companyId: companyId);
  }
}

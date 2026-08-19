import 'package:dartz/dartz.dart';
import 'package:el_hamaky_store/core/errors/failure.dart';
import 'package:el_hamaky_store/features/home/domain/entities/package_entity.dart';

abstract class PackageRepo {
  Future<Either<Failure, List<PackageEntity>>> getPackges({
    required String companyId,
  });
}

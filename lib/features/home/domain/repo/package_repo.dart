import 'package:dartz/dartz.dart';
import 'package:supabase_test/core/errors/failure.dart';
import 'package:supabase_test/features/home/domain/entities/package_entity.dart';

abstract class PackageRepo {
  Future<Either<Failure, List<PackageEntity>>> getPackges({
    required String companyId,
  });
}

import 'package:dartz/dartz.dart';
import 'package:supabase_test/core/errors/failure.dart';
import 'package:supabase_test/features/auth/domain/entities/user_entity.dart';
import 'package:supabase_test/features/auth/domain/repo/auth_repo.dart';

class GetCurrentUserUseCase {
  final AuthRepo _authRepo;

  GetCurrentUserUseCase({required this._authRepo});
  Future<Either<Failure, UserEntity?>> call() {
    return _authRepo.getCurrentUser();
  }
}

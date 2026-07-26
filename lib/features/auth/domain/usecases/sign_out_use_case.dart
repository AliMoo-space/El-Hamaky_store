import 'package:dartz/dartz.dart';
import 'package:supabase_test/core/errors/failure.dart';
import 'package:supabase_test/features/auth/domain/repo/auth_repo.dart';

class SignOutUseCase {
  final AuthRepo _authRepo;

  SignOutUseCase({required this._authRepo});
  Future<Either<Failure, Unit>> call() {
    return _authRepo.signOut();
  }
}

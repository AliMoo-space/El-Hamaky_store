import 'package:dartz/dartz.dart';
import 'package:supabase_test/core/errors/failure.dart';
import 'package:supabase_test/features/auth/domain/repo/auth_repo.dart';

class SignInUseCase {
  final AuthRepo _authRepo;

  SignInUseCase({required this._authRepo});
  Future<Either<Failure, Unit>> call(String email, String password) {
    return _authRepo.signIn(email, password);
  }
}

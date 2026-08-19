import 'package:dartz/dartz.dart';
import 'package:el_hamaky_store/core/errors/failure.dart';
import 'package:el_hamaky_store/features/auth/domain/repo/auth_repo.dart';

class SignInUseCase {
  final AuthRepo _authRepo;

  SignInUseCase({required this._authRepo});
  Future<Either<Failure, Unit>> call(String email, String password) {
    return _authRepo.signIn(email, password);
  }
}

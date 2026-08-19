import 'package:dartz/dartz.dart';
import 'package:el_hamaky_store/core/errors/failure.dart';
import 'package:el_hamaky_store/features/auth/domain/repo/auth_repo.dart';

class SignOutUseCase {
  final AuthRepo _authRepo;

  SignOutUseCase({required this._authRepo});
  Future<Either<Failure, Unit>> call() {
    return _authRepo.signOut();
  }
}

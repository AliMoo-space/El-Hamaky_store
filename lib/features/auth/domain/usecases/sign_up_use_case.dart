import 'package:dartz/dartz.dart';
import 'package:el_hamaky_store/core/errors/failure.dart';
import 'package:el_hamaky_store/features/auth/domain/repo/auth_repo.dart';

class SignUpUseCase {
  final AuthRepo _authRepo;

  SignUpUseCase({required this._authRepo});
  Future<Either<Failure, Unit>> call({
    required String email,
    required String password,
    required String phone,
    required String fullName,
  }) {
    return _authRepo.signUp(
      email: email,
      password: password,
      phone: phone,
      fullName: fullName,
    );
  }
}

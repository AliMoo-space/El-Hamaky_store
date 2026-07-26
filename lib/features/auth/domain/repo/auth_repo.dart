import 'package:dartz/dartz.dart';
import 'package:supabase_test/core/errors/failure.dart';
import 'package:supabase_test/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepo {
  Future<Either<Failure, Unit>> signIn(String email, String password);
  Future<Either<Failure, Unit>> signUp({
    required String email,
    required String password,
    required String phone,
    required String fullName,
  });
  Future<Either<Failure, Unit>> signOut();
  Future<Either<Failure, UserEntity?>> getCurrentUser();
}

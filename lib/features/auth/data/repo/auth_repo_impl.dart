import 'package:dartz/dartz.dart';
import 'package:supabase_test/core/errors/exception.dart';
import 'package:supabase_test/core/errors/failure.dart';
import 'package:supabase_test/features/auth/data/datasource/auth_remote_data_source.dart';
import 'package:supabase_test/features/auth/domain/entities/user_entity.dart';
import 'package:supabase_test/features/auth/domain/repo/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepoImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, Unit>> signIn(String email, String password) async {
    try {
      await remoteDataSource.signIn(email, password);
      return Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Unit>> signUp({
    required String email,
    required String password,
    required String phone,
    required String fullName,
  }) async {
    try {
      await remoteDataSource.signUp(
        email: email,
        password: password,
        phone: phone,
        fullName: fullName,
      );
      return Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Unit>> signOut() async {
    try {
      await remoteDataSource.signOut();
      return Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, UserEntity?>> getCurrentUser() async {
    try {
      final user = await remoteDataSource.getCurrentUser();
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}

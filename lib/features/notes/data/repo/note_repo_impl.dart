import 'package:dartz/dartz.dart';
import 'package:el_hamaky_store/core/errors/exception.dart';
import 'package:el_hamaky_store/core/errors/failure.dart';
import 'package:el_hamaky_store/features/notes/data/datasource/note_remote_data_source.dart';
import 'package:el_hamaky_store/features/notes/domain/entities/note_entity.dart';
import 'package:el_hamaky_store/features/notes/domain/repo/note_repo.dart';

class NoteRepoImpl implements NoteRepo {
  final NoteRemoteDataSource remoteDataSource;

  NoteRepoImpl({required this.remoteDataSource});
  @override
  Future<Either<Failure, Unit>> addNote(String body) async {
    try {
      await remoteDataSource.addNote(body);

      return const Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteNote(int id) async {
    try {
      await remoteDataSource.deleteNote(id);
      return const Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<NoteEntity>>> getNotes() async {
    try {
      final notes = await remoteDataSource.getNotes();

      return Right(notes);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateNote({
    required String body,
    required int id,
  }) async {
    try {
      await remoteDataSource.updateNote(id: id, body: body);
      return Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}

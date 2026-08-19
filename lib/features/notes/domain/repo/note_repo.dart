import 'package:dartz/dartz.dart';
import 'package:el_hamaky_store/core/errors/failure.dart';
import 'package:el_hamaky_store/features/notes/domain/entities/note_entity.dart';

abstract class NoteRepo {
  Future<Either<Failure, List<NoteEntity>>> getNotes();
  Future<Either<Failure, Unit>> addNote(String body);
  Future<Either<Failure, Unit>> deleteNote(int id);
  Future<Either<Failure, Unit>> updateNote({
    required String body,
    required int id,
  });
}

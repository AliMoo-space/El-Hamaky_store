import 'package:dartz/dartz.dart';
import 'package:supabase_test/core/errors/failure.dart';
import 'package:supabase_test/features/notes/domain/entities/note_entity.dart';

abstract class NoteRepo {
  Future<Either<Failure, List<NoteEntity>>> getNotes();
  Future<Either<Failure, Unit>> addNote(String body);
  Future<Either<Failure, Unit>> deleteNote(int id);
  Future<Either<Failure, Unit>> updateNote({
    required String body,
    required int id,
  });
}

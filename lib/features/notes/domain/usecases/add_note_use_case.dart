import 'package:dartz/dartz.dart';
import 'package:supabase_test/core/errors/failure.dart';
import 'package:supabase_test/features/notes/domain/repo/note_repo.dart';

class AddNoteUseCase {
  final NoteRepo repo;

  AddNoteUseCase({required this.repo});
  Future<Either<Failure, Unit>> call(String body) {
    if (body.trim().isEmpty) {
      return Future.value(
        const Left(ValidationFailure('Note body cannot be empty.')),
      );
    }
    return repo.addNote(body);
  }
}

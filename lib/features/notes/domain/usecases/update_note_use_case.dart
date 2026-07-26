import 'package:dartz/dartz.dart';
import 'package:supabase_test/core/errors/failure.dart';
import 'package:supabase_test/features/notes/domain/repo/note_repo.dart';

class UpdateNoteUseCase {
  final NoteRepo repo;

  UpdateNoteUseCase({required this.repo});

  Future<Either<Failure, Unit>> call({required String body, required int id}) {
    if (body.trim().isEmpty) {
      return Future.value(
        const Left(ValidationFailure('Note body cannot be empty.')),
      );
    }

    return repo.updateNote(body: body, id: id);
  }
}

import 'package:dartz/dartz.dart';
import 'package:supabase_test/core/errors/failure.dart';
import 'package:supabase_test/features/notes/domain/repo/note_repo.dart';

class DeleteNoteUseCase {
  final NoteRepo repo;

  DeleteNoteUseCase({required this.repo});

  Future<Either<Failure, Unit>> call(int id) {
    return repo.deleteNote(id);
  }
}

import 'package:dartz/dartz.dart';
import 'package:el_hamaky_store/core/errors/failure.dart';
import 'package:el_hamaky_store/features/notes/domain/repo/note_repo.dart';

class DeleteNoteUseCase {
  final NoteRepo repo;

  DeleteNoteUseCase({required this.repo});

  Future<Either<Failure, Unit>> call(int id) {
    return repo.deleteNote(id);
  }
}

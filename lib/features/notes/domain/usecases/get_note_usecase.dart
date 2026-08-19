import 'package:dartz/dartz.dart';
import 'package:el_hamaky_store/core/errors/failure.dart';
import 'package:el_hamaky_store/features/notes/domain/entities/note_entity.dart';
import 'package:el_hamaky_store/features/notes/domain/repo/note_repo.dart';

class GetNoteUseCase {
  final NoteRepo repo;

  GetNoteUseCase({required this.repo});

  Future<Either<Failure, List<NoteEntity>>> call() {
    return repo.getNotes();
  }
}

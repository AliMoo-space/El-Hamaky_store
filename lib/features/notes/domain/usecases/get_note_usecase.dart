import 'package:dartz/dartz.dart';
import 'package:supabase_test/core/errors/failure.dart';
import 'package:supabase_test/features/notes/domain/entities/note_entity.dart';
import 'package:supabase_test/features/notes/domain/repo/note_repo.dart';

class GetNoteUseCase {
  final NoteRepo repo;

  GetNoteUseCase({required this.repo});

  Future<Either<Failure, List<NoteEntity>>> call() {
    return repo.getNotes();
  }
}

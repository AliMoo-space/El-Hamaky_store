import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:el_hamaky_store/core/errors/failure.dart';
import 'package:el_hamaky_store/features/notes/domain/entities/note_entity.dart';
import 'package:el_hamaky_store/features/notes/domain/repo/note_repo.dart';
import 'package:el_hamaky_store/features/notes/domain/usecases/add_note_use_case.dart';

class _FakeNoteRepo implements NoteRepo {
  @override
  Future<Either<Failure, Unit>> addNote(String body) async {
    return const Right(unit);
  }

  @override
  Future<Either<Failure, Unit>> deleteNote(int id) async {
    return const Right(unit);
  }

  @override
  Future<Either<Failure, List<NoteEntity>>> getNotes() async {
    return const Right(<NoteEntity>[]);
  }

  @override
  Future<Either<Failure, Unit>> updateNote({
    required String body,
    required int id,
  }) async {
    return const Right(unit);
  }
}

void main() {
  test('returns validation failure for empty body', () async {
    final useCase = AddNoteUseCase(repo: _FakeNoteRepo());

    final result = await useCase('   ');

    expect(result.isLeft(), isTrue);
    result.fold((failure) {
      expect(failure, isA<ValidationFailure>());
      expect(failure.message, 'Note body cannot be empty.');
    }, (_) => fail('Expected validation failure'));
  });
}

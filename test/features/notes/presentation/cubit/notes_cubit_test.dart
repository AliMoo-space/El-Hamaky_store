import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:el_hamaky_store/core/errors/failure.dart';
import 'package:el_hamaky_store/features/notes/domain/entities/note_entity.dart';
import 'package:el_hamaky_store/features/notes/domain/repo/note_repo.dart';
import 'package:el_hamaky_store/features/notes/domain/usecases/add_note_use_case.dart';
import 'package:el_hamaky_store/features/notes/domain/usecases/delete_note_use_case.dart';
import 'package:el_hamaky_store/features/notes/domain/usecases/get_note_usecase.dart';
import 'package:el_hamaky_store/features/notes/domain/usecases/update_note_use_case.dart';
import 'package:el_hamaky_store/features/notes/presentation/cubit/notes_cubit.dart';

class _FakeNoteRepo implements NoteRepo {
  _FakeNoteRepo(this._notes);

  final List<NoteEntity> _notes;

  @override
  Future<Either<Failure, Unit>> addNote(String body) async {
    final nextId = _notes.isEmpty ? 1 : _notes.last.id + 1;
    _notes.add(
      NoteEntity(
        id: nextId,
        body: body,
        createdAt: DateTime(2026, 1, 1, 12, 0, nextId),
      ),
    );
    return const Right(unit);
  }

  @override
  Future<Either<Failure, Unit>> deleteNote(int id) async {
    _notes.removeWhere((note) => note.id == id);
    return const Right(unit);
  }

  @override
  Future<Either<Failure, List<NoteEntity>>> getNotes() async {
    return Right(List<NoteEntity>.unmodifiable(_notes));
  }

  @override
  Future<Either<Failure, Unit>> updateNote({
    required String body,
    required int id,
  }) async {
    final index = _notes.indexWhere((note) => note.id == id);

    if (index == -1) {
      return const Left(ServerFailure('Note not found'));
    }

    _notes[index] = _notes[index].copyWith(body: body);
    return const Right(unit);
  }
}

NotesCubit _createCubit(List<NoteEntity> notes) {
  final repo = _FakeNoteRepo(notes);

  return NotesCubit(
    getNoteUseCase: GetNoteUseCase(repo: repo),
    addNoteUseCase: AddNoteUseCase(repo: repo),
    deleteNoteUseCase: DeleteNoteUseCase(repo: repo),
    updateNoteUseCase: UpdateNoteUseCase(repo: repo),
  );
}

void main() {
  test('updates note in place without changing order', () async {
    final cubit = _createCubit([
      NoteEntity(id: 1, body: 'First', createdAt: DateTime(2026, 1, 1, 12, 0)),
      NoteEntity(id: 2, body: 'Second', createdAt: DateTime(2026, 1, 1, 12, 1)),
    ]);

    await cubit.getNotes();
    await cubit.updateNote(id: 2, body: 'Second edited');

    expect(cubit.state, isA<NotesLoaded>());
    final loaded = cubit.state as NotesLoaded;
    expect(loaded.notes.map((note) => note.id).toList(), [1, 2]);
    expect(loaded.notes[1].body, 'Second edited');
  });

  test('deletes note from current loaded list', () async {
    final cubit = _createCubit([
      NoteEntity(id: 1, body: 'First', createdAt: DateTime(2026, 1, 1, 12, 0)),
      NoteEntity(id: 2, body: 'Second', createdAt: DateTime(2026, 1, 1, 12, 1)),
    ]);

    await cubit.getNotes();
    await cubit.deleteNote(1);

    expect(cubit.state, isA<NotesLoaded>());
    final loaded = cubit.state as NotesLoaded;
    expect(loaded.notes.map((note) => note.id).toList(), [2]);
  });
}

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:el_hamaky_store/features/notes/domain/entities/note_entity.dart';
import 'package:el_hamaky_store/features/notes/domain/usecases/add_note_use_case.dart';
import 'package:el_hamaky_store/features/notes/domain/usecases/delete_note_use_case.dart';
import 'package:el_hamaky_store/features/notes/domain/usecases/get_note_usecase.dart';
import 'package:el_hamaky_store/features/notes/domain/usecases/update_note_use_case.dart';

part 'notes_state.dart';

class NotesCubit extends Cubit<NotesState> {
  final GetNoteUseCase getNoteUseCase;
  final AddNoteUseCase addNoteUseCase;
  final DeleteNoteUseCase deleteNoteUseCase;
  final UpdateNoteUseCase updateNoteUseCase;

  NotesCubit({
    required this.getNoteUseCase,
    required this.addNoteUseCase,
    required this.deleteNoteUseCase,
    required this.updateNoteUseCase,
  }) : super(NotesInitial());

  Future<void> getNotes({bool showLoading = true}) async {
    if (showLoading && state is! NotesLoaded) {
      emit(NotesLoading());
    }

    final result = await getNoteUseCase();

    result.fold(
      (failure) {
        emit(NotesError(failure.message));
      },
      (notes) {
        emit(NotesLoaded(notes));
      },
    );
  }

  Future<void> addNote(String body) async {
    final result = await addNoteUseCase(body);

    result.fold(
      (failure) {
        emit(NotesError(failure.message));
      },
      (_) async {
        await getNotes(showLoading: false);
      },
    );
  }

  Future<void> updateNote({required int id, required String body}) async {
    final result = await updateNoteUseCase(id: id, body: body);

    result.fold(
      (failure) {
        emit(NotesError(failure.message));
      },
      (_) {
        final currentState = state;

        if (currentState is NotesLoaded) {
          final updatedNotes = currentState.notes
              .map((note) => note.id == id ? note.copyWith(body: body) : note)
              .toList();

          emit(NotesLoaded(updatedNotes));
          return;
        }

        getNotes(showLoading: false);
      },
    );
  }

  Future<void> deleteNote(int id) async {
    final result = await deleteNoteUseCase(id);

    result.fold(
      (failure) {
        emit(NotesError(failure.message));
      },
      (_) {
        final currentState = state;

        if (currentState is NotesLoaded) {
          final updatedNotes = currentState.notes
              .where((note) => note.id != id)
              .toList();

          emit(NotesLoaded(updatedNotes));
          return;
        }

        getNotes(showLoading: false);
      },
    );
  }
}

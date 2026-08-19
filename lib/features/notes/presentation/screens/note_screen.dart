import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:el_hamaky_store/core/services/service_locator.dart';
import 'package:el_hamaky_store/features/notes/domain/entities/note_entity.dart';
import 'package:el_hamaky_store/features/notes/presentation/cubit/notes_cubit.dart';
import 'package:el_hamaky_store/features/notes/presentation/widgets/empty_notes_view.dart';
import 'package:el_hamaky_store/features/notes/presentation/widgets/loading_view.dart';
import 'package:el_hamaky_store/features/notes/presentation/widgets/note_dialog.dart';
import 'package:el_hamaky_store/features/notes/presentation/widgets/note_item.dart';
import 'package:el_hamaky_store/features/notes/presentation/widgets/notes_error_view.dart';

class NoteScreen extends StatelessWidget {
  const NoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<NotesCubit>()..getNotes(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: const Text('Notes')),
            body: BlocBuilder<NotesCubit, NotesState>(
              builder: (context, state) {
                if (state is NotesLoading) {
                  return const NotesLoadingView();
                }

                if (state is NotesError) {
                  return NotesErrorView(
                    message: state.message,
                    onRetry: () => context.read<NotesCubit>().getNotes(),
                  );
                }

                if (state is NotesLoaded) {
                  if (state.notes.isEmpty) {
                    return NotesEmptyView(
                      onRefresh: () => _refreshNotes(context),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () => _refreshNotes(context),
                    child: ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(16),
                      itemCount: state.notes.length,
                      separatorBuilder: (_, index) =>
                          const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final note = state.notes[index];

                        return NoteItem(
                          key: ValueKey(note.id),
                          note: note,
                          onEdit: () => _saveNote(context, note: note),
                          onDelete: () =>
                              context.read<NotesCubit>().deleteNote(note.id),
                        );
                      },
                    ),
                  );
                }

                return const NotesLoadingView(message: 'Preparing notes...');
              },
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () => _saveNote(context),
              child: const Icon(Icons.add),
            ),
          );
        },
      ),
    );
  }
}

Future<void> _saveNote(BuildContext context, {NoteEntity? note}) async {
  final cubit = context.read<NotesCubit>();
  final messenger = ScaffoldMessenger.of(context);
  final body = await NoteDialog.show(context, note: note);

  if (!context.mounted) {
    return;
  }

  if (body == null) {
    return;
  }

  final trimmedBody = body.trim();

  if (trimmedBody.isEmpty) {
    messenger.showSnackBar(
      const SnackBar(
        backgroundColor: Colors.red,
        content: Text('Note cannot be empty.'),
      ),
    );
    return;
  }

  if (note == null) {
    await cubit.addNote(trimmedBody);
    return;
  }

  await cubit.updateNote(id: note.id, body: trimmedBody);
}

Future<void> _refreshNotes(BuildContext context) {
  return context.read<NotesCubit>().getNotes(showLoading: false);
}

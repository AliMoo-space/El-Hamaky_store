import 'package:supabase_test/features/notes/data/models/note_model.dart';

abstract class NoteRemoteDataSource {
  Future<List<NoteModel>> getNotes();
  Future<void> addNote(String body);
  Future<void> updateNote({required int id, required String body});
  Future<void> deleteNote(int id);
}

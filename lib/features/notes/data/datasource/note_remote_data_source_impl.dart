import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:el_hamaky_store/core/errors/exception.dart';
import 'package:el_hamaky_store/features/notes/data/datasource/note_remote_data_source.dart';
import 'package:el_hamaky_store/features/notes/data/models/note_model.dart';

class NoteRemoteDataSourceImpl implements NoteRemoteDataSource {
  final SupabaseClient supabase;

  NoteRemoteDataSourceImpl({required this.supabase});
  @override
  Future<void> addNote(String body) async {
    try {
      await supabase.from('notes').insert({'body': body});
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    }
  }

  @override
  Future<void> deleteNote(int id) async {
    try {
      await supabase.from('notes').delete().eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    }
  }

  @override
  Future<List<NoteModel>> getNotes() async {
    try {
      final response = await supabase
          .from('notes')
          .select()
          .order('created_at', ascending: true);

      return (response as List)
          .map((json) => NoteModel.fromJson(Map<String, dynamic>.from(json)))
          .toList();
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    }
  }

  @override
  Future<void> updateNote({required int id, required String body}) async {
    try {
      await supabase.from('notes').update({'body': body}).eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    }
  }
}

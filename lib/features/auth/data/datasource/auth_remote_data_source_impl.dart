import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:el_hamaky_store/core/errors/exception.dart';
import 'package:el_hamaky_store/features/auth/data/datasource/auth_remote_data_source.dart';
import 'package:el_hamaky_store/features/auth/data/models/user_model.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient supabase;

  AuthRemoteDataSourceImpl({required this.supabase});
  @override
  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final user = supabase.auth.currentUser;

      if (user == null) {
        return null;
      }

      final response = await supabase
          .from('profiles')
          .select()
          .eq('id', user.id)
          .single();

      return UserModel.fromJson(response);
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } on AuthException catch (e) {
      throw ServerException(e.message);
    }
  }

  @override
  Future<void> signIn(String email, String password) async {
    try {
      await supabase.auth.signInWithPassword(email: email, password: password);
    } on AuthApiException catch (e) {
      throw ServerException(e.message);
    }
  }

  @override
  Future<void> signUp({
    required String email,
    required String password,
    required String phone,
    required String fullName,
  }) async {
    try {
      await supabase.auth.signUp(
        email: email,
        password: password,

        data: {'full_name': fullName, 'phone': phone},
      );
    } on AuthApiException catch (e) {
      throw ServerException(e.message);
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await supabase.auth.signOut();
    } on AuthApiException catch (e) {
      throw ServerException(e.message);
    }
  }
}

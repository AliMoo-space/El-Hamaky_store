import 'package:el_hamaky_store/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel?> getCurrentUser();
  Future<void> signIn(String email, String password);
  Future<void> signOut();
  Future<void> signUp({
    required String email,
    required String password,
    required String phone,
    required String fullName,
  });
}

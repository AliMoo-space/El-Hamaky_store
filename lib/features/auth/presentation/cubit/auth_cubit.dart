import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:el_hamaky_store/features/auth/domain/entities/user_entity.dart';
import 'package:el_hamaky_store/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:el_hamaky_store/features/auth/domain/usecases/sign_in_use_case.dart';
import 'package:el_hamaky_store/features/auth/domain/usecases/sign_out_use_case.dart';
import 'package:el_hamaky_store/features/auth/domain/usecases/sign_up_use_case.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final GetCurrentUserUseCase getCurrentUserUseCase;
  final SignInUseCase signInUseCase;
  final SignUpUseCase signUpUseCase;
  final SignOutUseCase signOutUseCase;
  UserEntity? currentUser;
  AuthCubit({
    required this.getCurrentUserUseCase,
    required this.signInUseCase,
    required this.signUpUseCase,
    required this.signOutUseCase,
  }) : super(AuthInitial());
  Future<void> getCurrentUser() async {
    final result = await getCurrentUserUseCase();

    result.fold(
      (failure) {
        currentUser = null;
        emit(AuthFailure(failure.message));
      },
      (user) {
        if (user == null) {
          currentUser = null;
          emit(Unauthenticated());
          return;
        }

        currentUser = user;
        emit(Authenticated(user));
      },
    );
  }

  Future<void> signIn({required String email, required String password}) async {
    emit(AuthLoading());

    final result = await signInUseCase(email, password);

    result.fold(
      (failure) {
        emit(AuthFailure(failure.message));
      },
      (_) async {
        await getCurrentUser();
      },
    );
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String phone,
    required String fullName,
  }) async {
    emit(AuthLoading());

    final result = await signUpUseCase(
      email: email,
      password: password,
      phone: phone,
      fullName: fullName,
    );

    result.fold(
      (failure) {
        emit(AuthFailure(failure.message));
      },
      (_) async {
        await getCurrentUser();
      },
    );
  }

  Future<void> signOut() async {
    emit(AuthLoading());

    final result = await signOutUseCase();

    result.fold(
      (failure) {
        emit(AuthFailure(failure.message));
      },
      (_) {
        currentUser = null;
        emit(Unauthenticated());
      },
    );
  }
}

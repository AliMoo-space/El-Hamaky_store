import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:el_hamaky_store/features/auth/domain/entities/user_entity.dart';
import 'package:el_hamaky_store/features/auth/domain/usecases/get_current_user_use_case.dart';

part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  final GetCurrentUserUseCase getCurrentUserUseCase;

  SplashCubit({required this.getCurrentUserUseCase}) : super(SplashInitial());

  Future<void> checkAuthStatus() async {
    emit(SplashLoading());

    final result = await getCurrentUserUseCase();

    result.fold((_) => emit(SplashUnauthenticated()), (user) {
      if (user == null) {
        emit(SplashUnauthenticated());
      } else {
        emit(SplashAuthenticated(user));
      }
    });
  }
}

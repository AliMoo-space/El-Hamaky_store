part of 'splash_cubit.dart';

sealed class SplashState extends Equatable {
  const SplashState();

  @override
  List<Object> get props => [];
}

final class SplashInitial extends SplashState {}

final class SplashLoading extends SplashState {}

final class SplashAuthenticated extends SplashState {
  final UserEntity user;

  const SplashAuthenticated(this.user);

  @override
  List<Object> get props => [user];
}

final class SplashUnauthenticated extends SplashState {}

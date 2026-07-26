part of 'package_cubit.dart';

sealed class PackageState extends Equatable {
  const PackageState();

  @override
  List<Object> get props => [];
}

final class PackageInitial extends PackageState {}

final class PackageLoading extends PackageState {}

final class PackageLoaded extends PackageState {
  final List<PackageEntity> packages;

  const PackageLoaded({required this.packages});
  @override
  List<Object> get props => [packages];
}

final class PackageError extends PackageState {
  final String message;
  const PackageError({required this.message});
  @override
  List<Object> get props => [message];
}

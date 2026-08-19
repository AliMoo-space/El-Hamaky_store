import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:el_hamaky_store/features/home/domain/entities/package_entity.dart';
import 'package:el_hamaky_store/features/home/domain/usecases/get_package_use_case.dart';

part 'package_state.dart';

class PackageCubit extends Cubit<PackageState> {
  final GetPackageUseCase getPackageUseCase;
  PackageCubit({required this.getPackageUseCase}) : super(PackageInitial());

  Future<void> getPackages({
    bool showLoading = true,
    required String companyId,
  }) async {
    if (showLoading && state is! PackageLoaded) {
      emit(PackageLoading());
    }

    final result = await getPackageUseCase(companyId: companyId);

    result.fold(
      (error) => emit(PackageError(message: error.message)),
      (packages) => emit(PackageLoaded(packages: packages)),
    );
  }
}

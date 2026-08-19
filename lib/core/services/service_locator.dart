import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:el_hamaky_store/features/auth/data/datasource/auth_remote_data_source.dart';
import 'package:el_hamaky_store/features/auth/data/datasource/auth_remote_data_source_impl.dart';
import 'package:el_hamaky_store/features/auth/data/repo/auth_repo_impl.dart';
import 'package:el_hamaky_store/features/auth/domain/repo/auth_repo.dart';
import 'package:el_hamaky_store/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:el_hamaky_store/features/auth/domain/usecases/sign_in_use_case.dart';
import 'package:el_hamaky_store/features/auth/domain/usecases/sign_out_use_case.dart';
import 'package:el_hamaky_store/features/auth/domain/usecases/sign_up_use_case.dart';
import 'package:el_hamaky_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:el_hamaky_store/features/home/data/datasource/company_remote_data_source.dart';
import 'package:el_hamaky_store/features/home/data/datasource/company_remote_data_source_impl.dart';
import 'package:el_hamaky_store/features/home/data/datasource/package_remote_data_source.dart';
import 'package:el_hamaky_store/features/home/data/datasource/package_remote_data_source_impl.dart';
import 'package:el_hamaky_store/features/home/data/repo/company_repo_impl.dart';
import 'package:el_hamaky_store/features/home/data/repo/package_repo_impl.dart';
import 'package:el_hamaky_store/features/home/domain/repo/company_repo.dart';
import 'package:el_hamaky_store/features/home/domain/repo/package_repo.dart';
import 'package:el_hamaky_store/features/home/domain/usecases/get_company_use_case.dart';
import 'package:el_hamaky_store/features/home/domain/usecases/get_package_use_case.dart';
import 'package:el_hamaky_store/features/home/presentation/cubit/company_cubit.dart';
import 'package:el_hamaky_store/features/home/presentation/cubit/package_cubit.dart';
import 'package:el_hamaky_store/features/notes/data/datasource/note_remote_data_source.dart';
import 'package:el_hamaky_store/features/notes/data/datasource/note_remote_data_source_impl.dart';
import 'package:el_hamaky_store/features/notes/data/repo/note_repo_impl.dart';
import 'package:el_hamaky_store/features/notes/domain/repo/note_repo.dart';
import 'package:el_hamaky_store/features/notes/domain/usecases/add_note_use_case.dart';
import 'package:el_hamaky_store/features/notes/domain/usecases/delete_note_use_case.dart';
import 'package:el_hamaky_store/features/notes/domain/usecases/get_note_usecase.dart';
import 'package:el_hamaky_store/features/notes/domain/usecases/update_note_use_case.dart';
import 'package:el_hamaky_store/features/notes/presentation/cubit/notes_cubit.dart';
import 'package:el_hamaky_store/features/splash/cubit/splash_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // =============================================
  // External Dependencies
  // =============================================

  /// Register Supabase client as a Lazy Singleton.
  /// One instance will be created when it's first requested.
  sl.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);

  // =============================================
  // Data Layer
  // =============================================

  sl.registerLazySingleton<NoteRemoteDataSource>(
    () => NoteRemoteDataSourceImpl(supabase: sl()),
  );
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(supabase: sl()),
  );
  sl.registerLazySingleton<CompanyRemoteDataSource>(
    () => CompanyRemoteDataSourceImpl(supabase: sl()),
  );
  sl.registerLazySingleton<PackageRemoteDataSource>(
    () => PackageRemoteDataSourceImpl(supabaseClient: sl()),
  );

  // =============================================
  // Domain Layer
  // =============================================

  sl.registerLazySingleton<NoteRepo>(
    () => NoteRepoImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<AuthRepo>(
    () => AuthRepoImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<CompanyRepo>(
    () => CompanyRepoImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<PackageRepo>(
    () => PackageRepoImpl(packageRemoteDataSource: sl()),
  );
  // =============================================
  // Use Cases
  // =============================================

  sl.registerLazySingleton<GetNoteUseCase>(() => GetNoteUseCase(repo: sl()));

  sl.registerLazySingleton<AddNoteUseCase>(() => AddNoteUseCase(repo: sl()));

  sl.registerLazySingleton<UpdateNoteUseCase>(
    () => UpdateNoteUseCase(repo: sl()),
  );

  sl.registerLazySingleton<DeleteNoteUseCase>(
    () => DeleteNoteUseCase(repo: sl()),
  );
  sl.registerLazySingleton<SignInUseCase>(() => SignInUseCase(authRepo: sl()));
  sl.registerLazySingleton<SignUpUseCase>(() => SignUpUseCase(authRepo: sl()));
  sl.registerLazySingleton<SignOutUseCase>(
    () => SignOutUseCase(authRepo: sl()),
  );
  sl.registerLazySingleton<GetCurrentUserUseCase>(
    () => GetCurrentUserUseCase(authRepo: sl()),
  );
  sl.registerLazySingleton<GetCompanyUseCase>(
    () => GetCompanyUseCase(companyRepo: sl()),
  );
  sl.registerLazySingleton<GetPackageUseCase>(
    () => GetPackageUseCase(packageRepo: sl()),
  );
  // =============================================
  // Presentation Layer
  // =============================================

  sl.registerFactory<NotesCubit>(
    () => NotesCubit(
      getNoteUseCase: sl(),
      addNoteUseCase: sl(),
      deleteNoteUseCase: sl(),
      updateNoteUseCase: sl(),
    ),
  );
  sl.registerFactory<SplashCubit>(
    () => SplashCubit(getCurrentUserUseCase: sl()),
  );
  sl.registerFactory<AuthCubit>(
    () => AuthCubit(
      signInUseCase: sl(),
      signUpUseCase: sl(),
      signOutUseCase: sl(),
      getCurrentUserUseCase: sl(),
    ),
  );
  sl.registerFactory<CompanyCubit>(() => CompanyCubit(getCompanyUseCase: sl()));
  sl.registerFactory<PackageCubit>(() => PackageCubit(getPackageUseCase: sl()));
}

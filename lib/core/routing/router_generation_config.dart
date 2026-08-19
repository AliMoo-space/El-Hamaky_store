import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:el_hamaky_store/core/routing/app_routes.dart';
import 'package:el_hamaky_store/core/routing/page_transition.dart';
import 'package:el_hamaky_store/core/services/service_locator.dart';
import 'package:el_hamaky_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:el_hamaky_store/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:el_hamaky_store/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:el_hamaky_store/features/home/presentation/cubit/company_cubit.dart';
import 'package:el_hamaky_store/features/home/presentation/cubit/package_cubit.dart';
import 'package:el_hamaky_store/features/home/presentation/screens/home_screen.dart';
import 'package:el_hamaky_store/features/notes/presentation/screens/note_screen.dart';
import 'package:el_hamaky_store/features/splash/cubit/splash_cubit.dart';
import 'package:el_hamaky_store/features/splash/splash_screen.dart';

class RouterGenerationConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.splashScreen,
    routes: [
      GoRoute(
        name: AppRoutes.splashScreen,
        path: AppRoutes.splashScreen,
        pageBuilder: (context, state) => slideTransitionPage(
          state: state,
          child: BlocProvider(
            create: (context) => sl<SplashCubit>(),
            child: const SplashScreen(),
          ),
        ),
      ),
      GoRoute(
        name: AppRoutes.signInScreen,
        path: AppRoutes.signInScreen,
        pageBuilder: (context, state) => slideTransitionPage(
          state: state,
          child: BlocProvider(
            create: (context) => sl<AuthCubit>(),
            child: const SignInScreen(),
          ),
        ),
      ),
      GoRoute(
        name: AppRoutes.signUpScreen,
        path: AppRoutes.signUpScreen,
        pageBuilder: (context, state) => slideTransitionPage(
          state: state,
          child: BlocProvider(
            create: (context) => sl<AuthCubit>(),
            child: const SignUpScreen(),
          ),
        ),
      ),
      GoRoute(
        name: AppRoutes.homeScreen,
        path: AppRoutes.homeScreen,
        pageBuilder: (context, state) => fadeTransitionPage(
          state: state,
          child: MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => sl<CompanyCubit>()..getCompanies(),
              ),
              BlocProvider(create: (context) => sl<PackageCubit>()),
            ],
            child: const HomeScreen(),
          ),
        ),
      ),
      GoRoute(
        name: AppRoutes.notesScreen,
        path: AppRoutes.notesScreen,
        builder: (context, state) => const NoteScreen(),
      ),
    ],
  );
}

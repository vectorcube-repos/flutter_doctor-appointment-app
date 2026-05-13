import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:doctor_appointment_app/core/config/dotenv_bootstrap.dart';
import 'package:doctor_appointment_app/core/routing/app_router.dart';
import 'package:doctor_appointment_app/core/services/dependency_injection/injection_container.dart';
import 'package:doctor_appointment_app/core/services/logging/app_bloc_observer.dart';
import 'package:doctor_appointment_app/core/services/logging/crash_reporting.dart';
import 'package:doctor_appointment_app/core/theme/app_theme.dart';
import 'package:doctor_appointment_app/core/services/auth/auth_session_notifier.dart';
import 'package:doctor_appointment_app/features/authentication/domain/usecases/clear_session_usecase.dart';
import 'package:doctor_appointment_app/features/authentication/domain/usecases/get_current_user_usecase.dart';
import 'package:doctor_appointment_app/features/authentication/domain/usecases/logout_usecase.dart';
import 'package:doctor_appointment_app/features/authentication/presentation/bloc/auth/auth_bloc.dart';
import 'package:doctor_appointment_app/features/authentication/presentation/bloc/auth/auth_state.dart';
import 'package:doctor_appointment_app/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:go_router/go_router.dart';

void main() {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      await loadAppDotenv();

      Bloc.observer = AppBlocObserver();

      FlutterError.onError = (details) {
        CrashReporting.recordFlutterFatalError(details);
      };

      PlatformDispatcher.instance.onError = (error, stack) {
        CrashReporting.recordError(
          error,
          stack,
          fatal: true,
          reason: 'PlatformDispatcher.onError',
        );
        return true;
      };

      try {
        await initDependencies();
      } catch (e, s) {
        CrashReporting.recordError(
          e,
          s,
          fatal: false,
          reason: 'initDependencies',
        );
        rethrow;
      }


      final getCurrentUserUseCase = sl<GetCurrentUserUseCase>();
      final authSessionNotifier = sl<AuthSessionNotifier>();
      final user = await getCurrentUserUseCase();
      final initialAuthState = user != null
          ? AuthState.authenticated(user)
          : AuthState.unauthenticated();
      final initialLocation =
          initialAuthState.status == AuthStatus.authenticated ? '/' : '/signin';

      runApp(
        MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => AuthBloc(
                getCurrentUserUseCase,
                sl<LogoutUseCase>(),
                sl<ClearSessionUseCase>(),
                authSessionNotifier,
                initialState: initialAuthState,
              ),
            ),
            BlocProvider(
              create: (_) =>
                  sl<ProfileBloc>()..add(const ProfileLoadRequested()),
            ),
          ],
          child: MainApp(initialLocation: initialLocation),
        ),
      );
    },
    (error, stack) {
      CrashReporting.recordError(
        error,
        stack,
        fatal: true,
        reason: 'runZonedGuarded',
      );
    },
  );
}

class MainApp extends StatefulWidget {
  const MainApp({
    super.key,
    required this.initialLocation,
  });

  final String initialLocation;

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  GoRouter? _router;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Create router once, after AuthBloc is available in the widget tree.
    final authBloc = context.read<AuthBloc>();
    _router ??= createRouter(
      authBloc: authBloc,
      initialLocation: widget.initialLocation,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(414, 896),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp.router(
        routerConfig: _router!,
        debugShowCheckedModeBanner: false,
        title: 'Furniture Ecommerce App',
        theme: AppTheme.light(),
        themeMode: ThemeMode.light,
      ),
    );
  }
}

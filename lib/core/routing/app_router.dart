import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:doctor_appointment_app/core/common/widgets/main_scaffold.dart';
import 'package:doctor_appointment_app/core/routing/go_router_refresh_stream.dart';
import 'package:doctor_appointment_app/core/common/screens/not_found_screen.dart';
import 'package:doctor_appointment_app/core/services/dependency_injection/injection_container.dart';
import 'package:doctor_appointment_app/features/authentication/presentation/bloc/auth/auth_bloc.dart';
import 'package:doctor_appointment_app/features/authentication/presentation/bloc/auth/auth_state.dart';
import 'package:doctor_appointment_app/features/authentication/presentation/bloc/signin/signin_bloc.dart';
import 'package:doctor_appointment_app/features/authentication/presentation/bloc/signup/signup_bloc.dart';
import 'package:doctor_appointment_app/features/authentication/presentation/screens/signin_screen.dart';
import 'package:doctor_appointment_app/features/authentication/presentation/screens/signup_screen.dart';
import 'package:doctor_appointment_app/features/checkout/presentation/screens/add_new_address_screen.dart';
import 'package:doctor_appointment_app/features/checkout/presentation/bloc/add_new_address_bloc.dart';
import 'package:doctor_appointment_app/features/checkout/presentation/bloc/choose_address_bloc.dart';
import 'package:doctor_appointment_app/features/checkout/presentation/screens/choose_address_screen.dart';
import 'package:doctor_appointment_app/features/checkout/presentation/screens/payment_completed_screen.dart';
import 'package:doctor_appointment_app/features/doctors/presentation/screens/appointment_confirmation_screen.dart';
import 'package:doctor_appointment_app/features/doctors/presentation/bloc/doctor_booking_bloc.dart';
import 'package:doctor_appointment_app/features/doctors/presentation/screens/doctor_booking_screen.dart';
import 'package:doctor_appointment_app/features/home/presentation/screens/home_screen.dart';
import 'package:doctor_appointment_app/features/home/presentation/bloc/home_bloc.dart';
import 'package:doctor_appointment_app/features/my_appointments/presentation/bloc/appointments_bloc.dart';
import 'package:doctor_appointment_app/features/my_appointments/presentation/screens/my_appointments_screen.dart';
import 'package:doctor_appointment_app/features/doctors/presentation/screens/doctors_screen.dart';
import 'package:doctor_appointment_app/features/doctors/presentation/bloc/doctors_bloc.dart';
import 'package:doctor_appointment_app/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:doctor_appointment_app/features/profile/presentation/bloc/profile_change_password_bloc.dart';
import 'package:doctor_appointment_app/features/profile/presentation/bloc/profile_edit_profile_bloc.dart';
import 'package:doctor_appointment_app/features/profile/presentation/screens/profile_change_password_screen.dart';
import 'package:doctor_appointment_app/features/profile/presentation/screens/profile_edit_profile_screen.dart';
import 'package:doctor_appointment_app/features/profile/presentation/screens/profile_screen.dart';
import 'package:go_router/go_router.dart';

// Define public routes (routes that don't require authentication)
const _publicRoutes = <String>{'/signin', '/signup'};

GoRouter createRouter({
  required AuthBloc authBloc,
  required String initialLocation,
}) {
  Widget buildDoctorsScreen(GoRouterState state) {
    return BlocProvider(
      create: (_) =>
          sl<DoctorsBloc>()..add(const GetDoctorsEvent()),
      child: const DoctorsScreen(),
    );
  }

  return GoRouter(
    refreshListenable: GoRouterRefreshStream(authBloc.stream),
    initialLocation: initialLocation,
    errorBuilder: (context, state) =>
        NotFoundScreen(error: state.error, location: state.uri.toString()),
    redirect: (context, state) {
      final authStatus = authBloc.state.status;
      final currentLocation = state.uri.path;
      final isPublicRoute = _publicRoutes.contains(currentLocation);
      final isUnauthenticatedFlow =
          authStatus == AuthStatus.unauthenticated ||
          authStatus == AuthStatus.accountDisabled;

      if (isUnauthenticatedFlow && !isPublicRoute) {
        return '/signin';
      }

      if (authStatus == AuthStatus.authenticated && isPublicRoute) {
        return '/';
      }

      return null;
    },
    routes: [
      // ------------------ PUBLIC ROUTES ------------------
      GoRoute(
        path: '/signin',
        name: 'signin',
        builder: (context, state) => BlocProvider(
          create: (_) => sl<SigninBloc>(),
          child: const LoginScreen(),
        ),
      ),
      GoRoute(
        path: '/signup',
        name: 'signup',
        builder: (context, state) => BlocProvider(
          create: (_) => sl<SignupBloc>(),
          child: const SignupScreen(),
        ),
      ),

      // ------------------ FULL-SCREEN ROUTES (no bottom nav) ------------------
      GoRoute(
        path: '/doctor-booking',
        name: 'doctor-booking',
        builder: (_, state) {
          final extra = state.extra;
          final map = extra is Map<String, dynamic>
              ? extra
              : const <String, dynamic>{};
          final doctorIdRaw = map['doctorId'];
          final doctorId = doctorIdRaw is int
              ? doctorIdRaw
              : int.tryParse(doctorIdRaw?.toString() ?? '') ?? 1;
          final ratingRaw = map['doctorRating'];
          final doctorRating = ratingRaw is num
              ? ratingRaw.toDouble()
              : (ratingRaw != null
                  ? double.tryParse(ratingRaw.toString())
                  : null);
          final doctorTotalReviews = map['doctorTotalReviews'] is int
              ? map['doctorTotalReviews'] as int
              : (map['doctorTotalReviews'] != null
                  ? int.tryParse(map['doctorTotalReviews'].toString())
                  : null);

          return BlocProvider(
            create: (_) =>
                sl<DoctorBookingBloc>()
                  ..add(DoctorBookingStarted(
                    doctorId: doctorId,
                    doctorRating: doctorRating,
                    doctorTotalReviews: doctorTotalReviews,
                  )),
            child: const DoctorBookingScreen(),
          );
        },
      ),
      GoRoute(
        path: '/doctor-booking/confirmation',
        name: 'appointment-confirmation',
        builder: (_, state) {
          final extra = state.extra;
          final map = extra is Map<String, dynamic>
              ? extra
              : const <String, dynamic>{};
          final dateLabel = map['dateLabel'] as String? ?? '';
          final timeLabel = map['timeLabel'] as String? ?? '';
          final doctorName = map['doctorName'] as String? ?? 'null';
          return AppointmentConfirmationScreen(
            dateLabel: dateLabel,
            timeLabel: timeLabel,
            doctorName: doctorName,
          );
        },
      ),
      GoRoute(
        path: '/doctors-preview',
        name: 'doctors-preview',
        builder: (_, state) => buildDoctorsScreen(state),
      ),
      GoRoute(path: '/cart', redirect: (_, _) => '/appointments'),
      GoRoute(
        path: '/checkout/choose-address',
        name: 'choose-address',
        builder: (_, _) => BlocProvider(
          create: (_) =>
              sl<ChooseAddressBloc>()..add(const GetAddressesEvent()),
          child: const ChooseAddressScreen(),
        ),
      ),
      GoRoute(
        path: '/checkout/add-new-address',
        name: 'add-new-address',
        builder: (_, _) => BlocProvider(
          create: (_) => sl<AddNewAddressBloc>(),
          child: const AddNewAddressScreen(),
        ),
      ),
      GoRoute(
        path: '/checkout/payment-completed',
        name: 'payment-completed',
        builder: (_, state) {
          final orderNumber = state.extra is String
              ? state.extra as String
              : null;
          return PaymentCompletedScreen(orderNumber: orderNumber);
        },
      ),
      GoRoute(
        path: '/profile/edit',
        name: 'profile-edit',
        builder: (context, _) {
          final profile = context.read<ProfileBloc>().state.profile;
          final bloc = sl<ProfileEditProfileBloc>();
          if (profile != null) {
            bloc.add(ProfileEditProfileInitialDataReceived(profile: profile));
          } else {
            bloc.add(const ProfileEditProfileLoadRequested());
          }
          return BlocProvider.value(
            value: bloc,
            child: const ProfileEditProfileScreen(),
          );
        },
      ),
      GoRoute(
        path: '/profile/change-password',
        name: 'profile-change-password',
        builder: (_, _) => BlocProvider(
          create: (_) => sl<ProfileChangePasswordBloc>(),
          child: const ProfileChangePasswordScreen(),
        ),
      ),

      // ------------------ PROTECTED ROUTES (with bottom nav) ------------------
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainScaffold(navigationShell: navigationShell);
        },
        branches: [
          // ------------------ HOME ------------------
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                name: 'home',
                builder: (_, _) => BlocProvider(
                  create: (_) =>
                      sl<HomeBloc>()..add(const GetHomeDashboardEvent()),
                  child: const HomeScreen(),
                ),
              ),
            ],
          ),

          // ------------------ DOCTORS ------------------
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/doctors',
                name: 'doctors',
                builder: (_, state) => buildDoctorsScreen(state),
              ),
            ],
          ),

          // ------------------ APPOINTMENTS ------------------
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/appointments',
                name: 'appointments',
                builder: (_, _) => BlocProvider(
                  create: (_) =>
                      sl<AppointmentsBloc>()
                        ..add(const AppointmentsFetchRequested()),
                  child: const MyAppointmentsScreen(),
                ),
              ),
            ],
          ),

          // ------------------ PROFILE ------------------
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                name: 'profile',
                builder: (_, _) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

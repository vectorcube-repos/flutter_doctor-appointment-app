import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:doctor_appointment_app/core/services/auth/auth_session_notifier.dart';
import 'package:doctor_appointment_app/core/services/logging/app_logger.dart';
import 'package:doctor_appointment_app/core/services/network/dio_client.dart';
import 'package:doctor_appointment_app/core/services/storage/secure_storage_service.dart';
import 'package:doctor_appointment_app/features/authentication/data/datasources/auth_remote_data_source.dart';
import 'package:doctor_appointment_app/features/authentication/data/repositories/auth_respository_impl.dart';
import 'package:doctor_appointment_app/features/authentication/domain/repositories/auth_repository.dart';
import 'package:doctor_appointment_app/features/authentication/domain/usecases/clear_session_usecase.dart';
import 'package:doctor_appointment_app/features/authentication/domain/usecases/get_current_user_usecase.dart';
import 'package:doctor_appointment_app/features/authentication/domain/usecases/logout_usecase.dart';
import 'package:doctor_appointment_app/features/authentication/domain/usecases/signin_usecase.dart';
import 'package:doctor_appointment_app/features/authentication/domain/usecases/signup_usecase.dart';
import 'package:doctor_appointment_app/features/authentication/presentation/bloc/signin/signin_bloc.dart';
import 'package:doctor_appointment_app/features/authentication/presentation/bloc/signup/signup_bloc.dart';
import 'package:doctor_appointment_app/features/checkout/data/datasources/address_remote_data_source.dart';
import 'package:doctor_appointment_app/features/checkout/data/datasources/order_remote_data_source.dart';
import 'package:doctor_appointment_app/features/checkout/data/repositories/address_repository_impl.dart';
import 'package:doctor_appointment_app/features/checkout/data/repositories/order_repository_impl.dart';
import 'package:doctor_appointment_app/features/checkout/data/services/razorpay_payment_service.dart';
import 'package:doctor_appointment_app/features/checkout/domain/repositories/address_repository.dart';
import 'package:doctor_appointment_app/features/checkout/domain/repositories/order_repository.dart';
import 'package:doctor_appointment_app/features/checkout/domain/use_cases/place_order_use_case.dart';
import 'package:doctor_appointment_app/features/checkout/domain/use_cases/verify_payment_use_case.dart';
import 'package:doctor_appointment_app/features/checkout/presentation/bloc/checkout_payment_bloc.dart';
import 'package:doctor_appointment_app/features/checkout/domain/use_cases/create_address_use_case.dart';
import 'package:doctor_appointment_app/features/checkout/domain/use_cases/get_addresses_use_case.dart';
import 'package:doctor_appointment_app/features/checkout/presentation/bloc/add_new_address_bloc.dart';
import 'package:doctor_appointment_app/features/checkout/presentation/bloc/choose_address_bloc.dart';
import 'package:doctor_appointment_app/features/home/data/datasources/home_remote_data_source.dart';
import 'package:doctor_appointment_app/features/home/data/repositories/home_repository_impl.dart';
import 'package:doctor_appointment_app/features/home/domain/repositories/home_repository.dart';
import 'package:doctor_appointment_app/features/home/domain/use_cases/get_home_dashboard_use_case.dart';
import 'package:doctor_appointment_app/features/home/presentation/bloc/home_bloc.dart';
import 'package:doctor_appointment_app/features/doctors/data/datasources/doctor_remote_data_source.dart';
import 'package:doctor_appointment_app/features/doctors/data/repositories/doctor_repository_impl.dart';
import 'package:doctor_appointment_app/features/doctors/domain/repositories/doctor_repository.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/book_appointment_use_case.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/get_doctor_slots_use_case.dart';
import 'package:doctor_appointment_app/features/doctors/domain/use_cases/get_doctors_use_case.dart';
import 'package:doctor_appointment_app/features/doctors/presentation/bloc/doctor_booking_bloc.dart';
import 'package:doctor_appointment_app/features/doctors/presentation/bloc/doctors_bloc.dart';
import 'package:doctor_appointment_app/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:doctor_appointment_app/features/profile/presentation/bloc/profile_edit_profile_bloc.dart';
import 'package:doctor_appointment_app/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:doctor_appointment_app/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:doctor_appointment_app/features/profile/domain/repositories/profile_repository.dart';
import 'package:doctor_appointment_app/features/profile/domain/use_cases/change_password_use_case.dart';
import 'package:doctor_appointment_app/features/profile/domain/use_cases/get_profile_use_case.dart';
import 'package:doctor_appointment_app/features/profile/domain/use_cases/update_profile_use_case.dart';
import 'package:doctor_appointment_app/features/profile/presentation/bloc/profile_change_password_bloc.dart';
import 'package:doctor_appointment_app/features/my_appointments/data/datasources/appointments_remote_data_source.dart';
import 'package:doctor_appointment_app/features/my_appointments/data/repositories/appointments_repository_impl.dart';
import 'package:doctor_appointment_app/features/my_appointments/domain/repositories/appointments_repository.dart';
import 'package:doctor_appointment_app/features/my_appointments/domain/use_cases/get_appointments_use_case.dart';
import 'package:doctor_appointment_app/features/my_appointments/presentation/bloc/appointments_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Service Locator for Dependency Injection
final sl = GetIt.instance;

/// Initialize all dependencies
///
/// Call this once at app startup in main.dart:
/// ```dart
/// await initDependencies();
/// ```
Future<void> initDependencies() async {
  // ---------------------------------------------------------------------------
  // External Dependencies (Third-party packages)
  // ---------------------------------------------------------------------------

  // SharedPreferences - Must be initialized asynchronously
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // FlutterSecureStorage
  sl.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(aOptions: AndroidOptions()),
  );

  // Logger
  sl.registerLazySingleton<Logger>(() => Logger());

  // ---------------------------------------------------------------------------
  // Core Services
  // ---------------------------------------------------------------------------

  // App Logger
  sl.registerLazySingleton<AppLogger>(
    () => AppLogger(logger: sl<Logger>()),
  );

  // Auth Session Notifier
  sl.registerLazySingleton<AuthSessionNotifier>(() => AuthSessionNotifier());

  // Secure Storage Service
  sl.registerLazySingleton<SecureStorageService>(
    () => SecureStorageServiceImpl(
      sl<FlutterSecureStorage>(),
      sl<SharedPreferences>(),
    ),
  );

  // Initialize SecureStorageService
  await sl<SecureStorageService>().init();

  // Network Client
  sl.registerLazySingleton<DioClient>(
    () => DioClient(
      sl<SecureStorageService>(),
      sessionNotifier: sl<AuthSessionNotifier>(),
    ),
  );

  // ---------------------------------------------------------------------------
  // Features - Authentication
  // ---------------------------------------------------------------------------

  // Data Sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl<DioClient>()),
  );

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      sl<AuthRemoteDataSource>(),
      sl<SecureStorageService>(),
    ),
  );

  // Use Cases
  sl.registerLazySingleton<SigninUseCase>(
    () => SigninUseCase(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<SignupUseCase>(
    () => SignupUseCase(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<LogoutUseCase>(
    () => LogoutUseCase(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<GetCurrentUserUseCase>(
    () => GetCurrentUserUseCase(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<ClearSessionUseCase>(
    () => ClearSessionUseCase(sl<AuthRepository>()),
  );

  // Blocs
  sl.registerFactory<SigninBloc>(() => SigninBloc(sl<SigninUseCase>()));

  sl.registerFactory<SignupBloc>(() => SignupBloc(sl<SignupUseCase>()));

  // ---------------------------------------------------------------------------
  // Features - Checkout
  // ---------------------------------------------------------------------------

  // Data Sources
  sl.registerLazySingleton<AddressRemoteDataSource>(
    () => AddressRemoteDataSourceImpl(sl<DioClient>()),
  );

  // Repository
  sl.registerLazySingleton<AddressRepository>(
    () => AddressRepositoryImpl(sl<AddressRemoteDataSource>()),
  );

  // Use Cases
  sl.registerLazySingleton<CreateAddressUseCase>(
    () => CreateAddressUseCase(sl<AddressRepository>()),
  );
  sl.registerLazySingleton<GetAddressesUseCase>(
    () => GetAddressesUseCase(sl<AddressRepository>()),
  );

  // Order
  sl.registerLazySingleton<OrderRemoteDataSource>(
    () => OrderRemoteDataSourceImpl(sl<DioClient>()),
  );
  sl.registerLazySingleton<OrderRepository>(
    () => OrderRepositoryImpl(sl<OrderRemoteDataSource>()),
  );
  sl.registerLazySingleton<PlaceOrderUseCase>(
    () => PlaceOrderUseCase(sl<OrderRepository>()),
  );
  sl.registerLazySingleton<VerifyPaymentUseCase>(
    () => VerifyPaymentUseCase(sl<OrderRepository>()),
  );
  sl.registerLazySingleton<RazorpayPaymentService>(
    () => RazorpayPaymentService(),
  );
  sl.registerFactory<CheckoutPaymentBloc>(
    () => CheckoutPaymentBloc(
      sl<PlaceOrderUseCase>(),
      sl<VerifyPaymentUseCase>(),
      sl<RazorpayPaymentService>(),
    ),
  );

  // ---------------------------------------------------------------------------
  // Features - Profile
  // ---------------------------------------------------------------------------

  // Data Sources
  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(sl<DioClient>()),
  );

  // Repository
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl<ProfileRemoteDataSource>()),
  );

  // Use Cases
  sl.registerLazySingleton<GetProfileUseCase>(
    () => GetProfileUseCase(sl<ProfileRepository>()),
  );
  sl.registerLazySingleton<UpdateProfileUseCase>(
    () => UpdateProfileUseCase(sl<ProfileRepository>()),
  );
  sl.registerLazySingleton<ChangePasswordUseCase>(
    () => ChangePasswordUseCase(sl<ProfileRepository>()),
  );

  // Blocs
  sl.registerFactory<ProfileBloc>(() => ProfileBloc(sl<GetProfileUseCase>()));
  sl.registerFactory<ProfileEditProfileBloc>(
    () => ProfileEditProfileBloc(
      sl<GetProfileUseCase>(),
      sl<UpdateProfileUseCase>(),
    ),
  );
  sl.registerFactory<ProfileChangePasswordBloc>(
    () => ProfileChangePasswordBloc(sl<ChangePasswordUseCase>()),
  );
  sl.registerFactory<ChooseAddressBloc>(
    () => ChooseAddressBloc(sl<GetAddressesUseCase>()),
  );
  sl.registerFactory<AddNewAddressBloc>(
    () => AddNewAddressBloc(sl<CreateAddressUseCase>()),
  );

  // ---------------------------------------------------------------------------
  // Features - Home
  // ---------------------------------------------------------------------------

  // Data Sources
  sl.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSourceImpl(sl<DioClient>()),
  );

  // Repository
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(sl<HomeRemoteDataSource>()),
  );

  // Use Cases
  sl.registerLazySingleton<GetHomeDashboardUseCase>(
    () => GetHomeDashboardUseCase(sl<HomeRepository>()),
  );

  // Blocs
  sl.registerFactory<HomeBloc>(() => HomeBloc(sl<GetHomeDashboardUseCase>()));

  // ---------------------------------------------------------------------------
  // Features - Doctors
  // ---------------------------------------------------------------------------

  // Data Sources
  sl.registerLazySingleton<DoctorRemoteDataSource>(
    () => DoctorRemoteDataSourceImpl(sl<DioClient>()),
  );

  // Repository
  sl.registerLazySingleton<DoctorRepository>(
    () => DoctorRepositoryImpl(sl<DoctorRemoteDataSource>()),
  );

  // Use Cases
  sl.registerLazySingleton<GetDoctorsUseCase>(
    () => GetDoctorsUseCase(sl<DoctorRepository>()),
  );
  sl.registerLazySingleton<GetDoctorSlotsUseCase>(
    () => GetDoctorSlotsUseCase(sl<DoctorRepository>()),
  );
  sl.registerLazySingleton<BookAppointmentUseCase>(
    () => BookAppointmentUseCase(sl<DoctorRepository>()),
  );

  // Blocs
  sl.registerFactory<DoctorsBloc>(
    () => DoctorsBloc(sl<GetDoctorsUseCase>()),
  );
  sl.  registerFactory<DoctorBookingBloc>(
    () => DoctorBookingBloc(
      sl<GetDoctorSlotsUseCase>(),
      sl<BookAppointmentUseCase>(),
    ),
  );

  // ---------------------------------------------------------------------------
  // Features - My Appointments
  // ---------------------------------------------------------------------------

  sl.registerLazySingleton<AppointmentsRemoteDataSource>(
    () => AppointmentsRemoteDataSourceImpl(sl<DioClient>()),
  );
  sl.registerLazySingleton<AppointmentsRepository>(
    () => AppointmentsRepositoryImpl(sl<AppointmentsRemoteDataSource>()),
  );
  sl.registerLazySingleton<GetAppointmentsUseCase>(
    () => GetAppointmentsUseCase(sl<AppointmentsRepository>()),
  );
  sl.registerFactory<AppointmentsBloc>(
    () => AppointmentsBloc(sl<GetAppointmentsUseCase>()),
  );
}

/// Clean up dependencies (useful for testing)
Future<void> resetDependencies() async {
  await sl.reset();
}

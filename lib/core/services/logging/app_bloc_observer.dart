import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:doctor_appointment_app/core/services/logging/crash_reporting.dart';

class AppBlocObserver extends BlocObserver {
  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    CrashReporting.recordError(
      error,
      stackTrace,
      fatal: false,
      reason: 'BLoC Error in ${bloc.runtimeType}',
    );

    super.onError(bloc, error, stackTrace);
  }
}

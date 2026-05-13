import 'package:flutter/material.dart';

/// Non-error diagnostics (always visible when attached to a console).
void logMessageToConsole(String message, {String tag = 'App'}) {
  // ignore: avoid_print
  print('[$tag] $message');
}

/// Writes errors to the process console so they show up in `flutter run`, Xcode,
/// Android logcat, and `idevicesyslog` — including profile/release builds where
/// [debugPrint]-only paths are easy to miss.
void logErrorToConsole(
  Object error,
  StackTrace? stack, {
  String context = 'Error',
}) {
  final buffer = StringBuffer()
    ..writeln('══════════ $context ══════════')
    ..writeln(error)
    ..writeln(stack ?? StackTrace.current)
    ..writeln('══════════════════════════════════════');
  // Intentional: [debugPrint] alone is often insufficient on physical devices
  // in non-debug builds; [print] still surfaces in attached tool consoles.
  // ignore: avoid_print
  print(buffer);

  FlutterError.dumpErrorToConsole(
    FlutterErrorDetails(
      exception: error,
      stack: stack,
      library: context,
    ),
  );
}

void logFlutterFrameworkErrorToConsole(FlutterErrorDetails details) {
  // ignore: avoid_print
  print(
    '══════════ Flutter framework ══════════\n'
    '${details.exceptionAsString()}\n'
    '${details.stack}',
  );
  FlutterError.dumpErrorToConsole(details);
}

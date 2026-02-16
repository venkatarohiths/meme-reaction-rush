import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';

import 'app.dart';
import 'core/logging/app_logger.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  ErrorWidget.builder = (FlutterErrorDetails details) => const Material(
    child: Center(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          'Unexpected rendering issue. Please restart the round.',
          textAlign: TextAlign.center,
        ),
      ),
    ),
  );

  FlutterError.onError = (FlutterErrorDetails details) {
    AppLogger.log(
      'Flutter framework error',
      level: LogLevel.error,
      error: details.exception,
      stackTrace: details.stack,
    );
  };

  PlatformDispatcher.instance.onError = (Object error, StackTrace stackTrace) {
    AppLogger.log(
      'Uncaught platform error',
      level: LogLevel.error,
      error: error,
      stackTrace: stackTrace,
    );
    return true;
  };

  runZonedGuarded(
    () => runApp(const MemeReactionRushApp()),
    (error, stackTrace) => AppLogger.log(
      'Uncaught zoned error',
      level: LogLevel.error,
      error: error,
      stackTrace: stackTrace,
    ),
  );
}

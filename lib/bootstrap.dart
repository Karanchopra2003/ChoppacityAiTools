import 'package:flutter/material.dart';
import 'package:choppacity_ai_tools/app.dart';
import 'package:choppacity_ai_tools/core/config/app_config.dart';
import 'package:choppacity_ai_tools/core/providers/core_providers.dart';
import 'package:choppacity_ai_tools/core/utils/app_logger.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> bootstrap(Flavor flavor) async {
  final binding = WidgetsFlutterBinding.ensureInitialized();

  AppConfig.init(flavor);

  final prefs = await SharedPreferences.getInstance();

  FlutterError.onError = (details) {
    AppLogger.e(
      'FlutterError',
      error: details.exception,
      stackTrace: details.stack,
    );
  };

  binding.platformDispatcher.onError = (error, stack) {
    AppLogger.e('PlatformDispatcher', error: error, stackTrace: stack);
    return true;
  };

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: const App(),
    ),
  );
}

import 'package:choppacity_ai_tools/core/constants/app_constants.dart';

enum Flavor { dev, staging, prod }

class AppConfig {
  const AppConfig._({
    required this.flavor,
    required this.baseUrl,
    required this.appName,
  });

  final Flavor flavor;
  final String baseUrl;
  final String appName;

  static AppConfig? _instance;

  static AppConfig get instance {
    final config = _instance;
    if (config == null) {
      throw StateError('AppConfig.init() must be called before use.');
    }
    return config;
  }

  bool get isProd => flavor == Flavor.prod;

  static AppConfig init(Flavor flavor) {
    return _instance = switch (flavor) {
      Flavor.dev => const AppConfig._(
          flavor: Flavor.dev,
          baseUrl: 'https://reqres.in/api',
          appName: '${AppConstants.appName} (Dev)',
        ),
      Flavor.staging => const AppConfig._(
          flavor: Flavor.staging,
          baseUrl: 'https://reqres.in/api',
          appName: '${AppConstants.appName} (Staging)',
        ),
      Flavor.prod => const AppConfig._(
          flavor: Flavor.prod,
          baseUrl: 'https://reqres.in/api',
          appName: AppConstants.appName,
        ),
    };
  }
}

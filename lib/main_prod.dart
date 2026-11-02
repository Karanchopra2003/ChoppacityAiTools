import 'package:choppacity_ai_tools/bootstrap.dart';
import 'package:choppacity_ai_tools/core/config/app_config.dart';

/// Entry point for the **prod** flavor.
///
/// Run with `flutter run -t lib/main_prod.dart`.
Future<void> main() => bootstrap(Flavor.prod);

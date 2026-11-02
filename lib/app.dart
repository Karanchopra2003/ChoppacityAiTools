import 'package:flutter/material.dart';
import 'package:choppacity_ai_tools/core/config/app_config.dart';
import 'package:choppacity_ai_tools/core/router/app_router.dart';
import 'package:choppacity_ai_tools/core/theme/app_theme.dart';
import 'package:choppacity_ai_tools/core/theme/theme_controller.dart';
import 'package:choppacity_ai_tools/l10n/generated/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);
    final themeMode = ref.watch(themeControllerProvider);

    return MaterialApp.router(
      title: AppConfig.instance.appName,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
    );
  }
}

import 'package:choppacity_ai_tools/features/project/presentation/views/projects_view.dart';
import 'package:choppacity_ai_tools/features/resume/presentation/views/resume_view.dart';
import 'package:flutter/foundation.dart';
import 'package:choppacity_ai_tools/core/router/app_routes.dart';
import 'package:choppacity_ai_tools/core/router/main_shell_view.dart';
// import 'package:choppacity_ai_tools/core/router/splash_view.dart';
import 'package:choppacity_ai_tools/features/ai_tools/presentation/views/ai_tools_view.dart';
// import 'package:choppacity_ai_tools/features/auth/presentation/viewmodels/auth_controller.dart';
// import 'package:choppacity_ai_tools/features/auth/presentation/views/login_view.dart';
import 'package:choppacity_ai_tools/features/history/presentation/views/history_view.dart';
import 'package:choppacity_ai_tools/features/home/presentation/views/home_view.dart';
import 'package:choppacity_ai_tools/features/settings/presentation/views/settings_view.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:choppacity_ai_tools/features/chatbot/presentation/widgets/chat_overlay.dart';
import 'package:choppacity_ai_tools/features/about/presentation/views/about_view.dart';

import 'package:choppacity_ai_tools/features/toxic_comment/presentation/views/toxic_comment_view.dart';
import 'package:choppacity_ai_tools/features/food_classifier/presentation/views/food_image_view.dart';
import 'package:choppacity_ai_tools/features/language_identifier/presentation/views/language_identifier_view.dart';
import 'package:choppacity_ai_tools/features/house_price/presentation/views/house_price_view.dart';
import 'package:choppacity_ai_tools/features/energy_demand/presentation/views/energy_demand_view.dart';
import 'package:choppacity_ai_tools/features/wake_word_detection/presentation/views/wake_word_detection_view.dart';

part 'app_router.g.dart';

@riverpod
GoRouter goRouter(Ref ref) {
  // final refresh = ValueNotifier<AuthStatus>(ref.read(authControllerProvider));
  // ref.listen<AuthStatus>(
  //   authControllerProvider,
  //   (_, next) => refresh.value = next,
  // );
  // ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: AppRoutes.home,
    debugLogDiagnostics: kDebugMode,
    // refreshListenable: refresh,
    // redirect: (context, state) {
    //   final status = ref.read(authControllerProvider);
    //   final location = state.matchedLocation;
    //
    //   if (status == AuthStatus.unknown) {
    //     return location == AppRoutes.splash ? null : AppRoutes.splash;
    //   }
    //
    //   final isLoggedIn = status == AuthStatus.authenticated;
    //   final isOnLoginFlow =
    //       location == AppRoutes.login || location == AppRoutes.splash;
    //
    //   if (!isLoggedIn) {
    //     return location == AppRoutes.login ? null : AppRoutes.login;
    //   }
    //   if (isOnLoginFlow) return AppRoutes.home;
    //   return null;
    // },
    routes: [
      // GoRoute(
      //   path: AppRoutes.splash,
      //   name: AppRoutes.splashName,
      //   builder: (context, state) => const SplashView(),
      // ),
      // GoRoute(
      //   path: AppRoutes.login,
      //   name: AppRoutes.loginName,
      //   builder: (context, state) => const LoginView(),
      // ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShellView(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                name: AppRoutes.homeName,
                builder: (context, state) => const HomeView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.aiTools,
                name: AppRoutes.aiToolsName,
                builder: (context, state) => const AiToolsView(),
                routes: [
                  GoRoute(
                    path: 'toxic-comment',
                    name: 'toxic-comment',
                    builder: (context, state) => const ToxicCommentView(),
                  ),
                  GoRoute(
                    path: 'food-classifier',
                    name: 'food-classifier',
                    builder: (context, state) => const FoodImageView(),
                  ),
                  GoRoute(
                    path: 'language-identifier',
                    name: 'language-identifier',
                    builder: (context, state) => const LanguageIdentifierView(),
                  ),
                  GoRoute(
                    path: 'house-price',
                    name: 'house-price',
                    builder: (context, state) => const HousePriceView(),
                  ),
                  GoRoute(
                    path: 'energy-demand',
                    name: 'energy-demand',
                    builder: (context, state) => const EnergyDemandView(),
                  ),
                  GoRoute(
                    path: 'wake-word-detection',
                    name: 'wake-word-detection',
                    builder: (context, state) => const WakeWordDetectionView(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.chat,
                name: AppRoutes.chatName,
                builder: (context, state) =>
                const ChatOverlay(fullScreen: true),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.history,
                name: AppRoutes.historyName,
                builder: (context, state) => const HistoryView(),
              ),
            ],
          ),
          // StatefulShellBranch(
          //   routes: [
          //     GoRoute(
          //       path: AppRoutes.settings,
          //       name: AppRoutes.settingsName,
          //       builder: (context, state) => const SettingsView(),
          //     ),
          //   ],
          // ),
        ],
      ),
      GoRoute(
        path: AppRoutes.settings,
        name: AppRoutes.settingsName,
        builder: (context, state) => const SettingsView(),
      ),
      GoRoute(
        path: AppRoutes.about,
        name: AppRoutes.aboutName,
        builder: (context, state) => const AboutView(),
      ),
      GoRoute(
        path: AppRoutes.projects,
        name: AppRoutes.projectsName,
        builder: (context, state) => const ProjectsView(),
      ),
      GoRoute(
        path: AppRoutes.resume,
        name: AppRoutes.resumeName,
        builder: (context, state) => const ResumeView(),
      ),
    ],
  );
}

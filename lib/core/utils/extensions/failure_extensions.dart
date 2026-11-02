import 'package:choppacity_ai_tools/core/error/failures.dart';
import 'package:choppacity_ai_tools/l10n/generated/app_localizations.dart';

extension FailureLocalizer on Failure {
  String localizedMessage(AppLocalizations l10n) => switch (this) {
        ServerFailure() => l10n.failureServer,
        NetworkFailure() => l10n.failureNetwork,
        TimeoutFailure() => l10n.failureTimeout,
        UnauthorizedFailure() => l10n.failureUnauthorized,
        CacheFailure() => l10n.failureCache,
        UnknownFailure() => l10n.failureUnknown,
      };
}

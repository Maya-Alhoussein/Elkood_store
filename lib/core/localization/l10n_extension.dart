import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../l10n/app_localizations.dart';
import '../network/api_exception.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}

/// Access translations from controllers, where there is no [BuildContext].
AppLocalizations get appL10n => AppLocalizations.of(Get.context!)!;

/// Translates an [ApiException] into the current UI language.
extension ApiExceptionL10n on ApiException {
  String localizedMessage(AppLocalizations l10n) => switch (type) {
        ApiErrorType.timeout => l10n.errorTimeout,
        ApiErrorType.noConnection => l10n.errorNoConnection,
        ApiErrorType.invalidCredentials => l10n.errorInvalidCredentials,
        ApiErrorType.usernameTaken => l10n.errorUsernameTaken,
        ApiErrorType.server => l10n.errorServer('${statusCode ?? '-'}'),
        ApiErrorType.unknown => l10n.errorUnknown,
      };
}

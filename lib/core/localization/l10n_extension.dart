import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../l10n/app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}

/// Access translations from controllers, where there is no [BuildContext].
AppLocalizations get appL10n => AppLocalizations.of(Get.context!)!;

import 'package:flutter/widgets.dart';

import '../../l10n/app_localizations.dart';

/// Form validators returning localized messages.
class Validators {
  const Validators(this._l10n);

  final AppLocalizations _l10n;

  static final _emailRegex = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');
  static final _phoneRegex = RegExp(r'^\+?[0-9\s-]{7,15}$');

  FormFieldValidator<String> get required =>
      (v) => (v == null || v.trim().isEmpty) ? _l10n.fieldRequired : null;

  FormFieldValidator<String> get username => (v) {
        if (v == null || v.trim().isEmpty) return _l10n.fieldRequired;
        if (v.trim().contains(' ')) return _l10n.usernameNoSpaces;
        return null;
      };

  FormFieldValidator<String> get email => (v) {
        if (v == null || v.trim().isEmpty) return _l10n.fieldRequired;
        if (!_emailRegex.hasMatch(v.trim())) return _l10n.invalidEmail;
        return null;
      };

  FormFieldValidator<String> get phone => (v) {
        if (v == null || v.trim().isEmpty) return _l10n.fieldRequired;
        if (!_phoneRegex.hasMatch(v.trim())) return _l10n.invalidPhone;
        return null;
      };

  FormFieldValidator<String> get password => (v) {
        if (v == null || v.isEmpty) return _l10n.fieldRequired;
        if (v.length < 6) return _l10n.passwordTooShort;
        return null;
      };

  FormFieldValidator<String> confirmPassword(String Function() original) =>
      (v) {
        if (v == null || v.isEmpty) return _l10n.fieldRequired;
        if (v != original()) return _l10n.passwordsDontMatch;
        return null;
      };
}

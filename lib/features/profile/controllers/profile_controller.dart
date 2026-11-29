import 'package:elkood_store/common_imports.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/services/auth_service.dart';
import '../../../data/models/user/user.dart';
import '../../../shared/widgets/confirm_dialog.dart';

class ProfileController extends GetxController {
  ProfileController(this._auth);

  final AuthService _auth;

  Rxn<User> get user => _auth.user;

  @override
  void onReady() {
    super.onReady();
    refreshProfile();
  }

  /// Silently refreshes the profile; the cached copy stays on failure.
  Future<void> refreshProfile() async {
    try {
      await _auth.refreshUser();
    } on ApiException {
      // Keep showing the locally stored profile.
    }
  }

  Future<void> logout() async {
    final l10n = appL10n;
    final confirmed = await showConfirmDialog(
      title: l10n.logout,
      message: l10n.logoutConfirm,
      confirmLabel: l10n.logout,
    );
    if (!confirmed) return;
    await _auth.logout();
    Get.offAllNamed(AppRoutes.login);
  }
}

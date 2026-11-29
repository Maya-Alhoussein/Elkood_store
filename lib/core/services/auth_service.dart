import 'package:get/get.dart';

import '../../data/models/user/user.dart';
import '../../data/repositories/auth_repository.dart';

/// Holds the logged-in user reactively for the whole app.
class AuthService extends GetxService {
  AuthService(this._repository);

  final AuthRepository _repository;

  late final Rxn<User> user = Rxn<User>(_repository.currentUser);

  bool get isLoggedIn => user.value != null;

  bool get isApiSession => _repository.isApiSession;

  Future<void> login(String username, String password) async {
    user.value = await _repository.login(
      username: username,
      password: password,
    );
  }

  Future<void> register({
    required String firstName,
    required String lastName,
    required String username,
    required String email,
    required String phone,
    required String password,
  }) async {
    user.value = await _repository.register(
      firstName: firstName,
      lastName: lastName,
      username: username,
      email: email,
      phone: phone,
      password: password,
    );
  }

  Future<void> refreshUser() async {
    user.value = await _repository.refreshCurrentUser();
  }

  Future<void> logout() async {
    await _repository.logout();
    user.value = null;
  }
}

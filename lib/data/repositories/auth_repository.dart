import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../../core/network/api_exception.dart';
import '../../core/storage/local_storage.dart';
import '../../core/storage/storage_keys.dart';
import '../models/user/user.dart';

/// Handles sign up, login and the persisted session.
///
/// fakestoreapi.com does not persist new users (`POST /users` only echoes an
/// id), so registered accounts are also kept locally (password hashed) to make
/// logging in with them possible later.
class AuthRepository {
  AuthRepository(this._api)
      : _session = LocalStorage(StorageKeys.sessionBox),
        _users = LocalStorage(StorageKeys.usersBox);

  static const _localPrefix = 'local-';

  final ApiClient _api;
  final LocalStorage _session;
  final LocalStorage _users;

  // ---------------------------------------------------------------- session

  User? get currentUser {
    final json = _session.readJson(StorageKeys.currentUser);
    return json == null ? null : User.fromJson(json);
  }

  bool get isLoggedIn => currentUser != null;

  /// `true` when the session comes from fakestoreapi.com rather than an
  /// account registered on this device.
  bool get isApiSession =>
      !(_session.readString(StorageKeys.token) ?? '').startsWith(_localPrefix);

  Future<void> _saveSession(User user, String token) async {
    await _session.writeJson(StorageKeys.currentUser, user.toJson());
    await _session.writeString(StorageKeys.token, token);
  }

  Future<void> logout() async {
    await _session.delete(StorageKeys.currentUser);
    await _session.delete(StorageKeys.token);
  }

  // ------------------------------------------------------------------ login

  Future<User> login({
    required String username,
    required String password,
  }) async {
    final localUser = _findLocalUser(username, password);
    if (localUser != null) {
      await _saveSession(localUser, '$_localPrefix${localUser.id}');
      return localUser;
    }

    final response = await _api.post(
      ApiEndpoints.login,
      data: {'username': username, 'password': password},
    );
    final token = (response as Map<String, dynamic>)['token'] as String;
    final user = await fetchUser(_userIdFromToken(token));
    await _saveSession(user, token);
    return user;
  }

  Future<User> fetchUser(int id) async {
    final json = await _api.get(ApiEndpoints.user(id));
    return User.fromJson(json as Map<String, dynamic>);
  }

  /// Refreshes the stored profile from the API (API accounts only).
  Future<User?> refreshCurrentUser() async {
    final user = currentUser;
    if (user == null || _isLocalAccount(user.username)) return user;
    final fresh = await fetchUser(user.id);
    await _session.writeJson(StorageKeys.currentUser, fresh.toJson());
    return fresh;
  }

  // --------------------------------------------------------------- register

  Future<User> register({
    required String firstName,
    required String lastName,
    required String username,
    required String email,
    required String phone,
    required String password,
  }) async {
    if (_isLocalAccount(username)) {
      throw const ApiException('This username is already taken.');
    }

    final body = {
      'username': username,
      'email': email,
      'password': password,
      'phone': phone,
      'name': {'firstname': firstName, 'lastname': lastName},
    };
    final response = await _api.post(ApiEndpoints.users, data: body);
    final id = (response as Map<String, dynamic>)['id'] as int;

    final user = User(
      id: id,
      username: username,
      email: email,
      phone: phone,
      name: UserName(firstname: firstName, lastname: lastName),
    );

    await _users.writeJson(username, {
      'user': user.toJson(),
      'passwordHash': _hash(password),
    });
    await _saveSession(user, '$_localPrefix$id');
    return user;
  }

  // ---------------------------------------------------------------- helpers

  bool _isLocalAccount(String username) => _users.readJson(username) != null;

  User? _findLocalUser(String username, String password) {
    final record = _users.readJson(username);
    if (record == null) return null;
    if (record['passwordHash'] != _hash(password)) {
      throw const ApiException('Username or password is incorrect.');
    }
    return User.fromJson(record['user'] as Map<String, dynamic>);
  }

  String _hash(String value) => sha256.convert(utf8.encode(value)).toString();

  /// The JWT returned by `/auth/login` carries the user id in `sub`.
  int _userIdFromToken(String token) {
    final payload = token.split('.')[1];
    final decoded = utf8.decode(base64Url.decode(base64Url.normalize(payload)));
    return (jsonDecode(decoded) as Map<String, dynamic>)['sub'] as int;
  }
}

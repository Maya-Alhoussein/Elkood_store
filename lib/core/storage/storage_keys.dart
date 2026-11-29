/// Names of Hive boxes and keys used across the app.
abstract class StorageKeys {
  // Boxes
  static const String sessionBox = 'session_box';
  static const String usersBox = 'registered_users_box';
  static const String cartBox = 'cart_box';
  static const String savedCartsBox = 'saved_carts_box';

  // Keys inside the session box
  static const String currentUser = 'current_user';
  static const String token = 'token';
  static const String languageCode = 'language_code';
}

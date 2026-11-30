// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'ELKOOD Store';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get loginSubtitle => 'Sign in to continue shopping';

  @override
  String get createAccount => 'Create account';

  @override
  String get registerSubtitle => 'Join us and start shopping in seconds';

  @override
  String get username => 'Username';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get firstName => 'First name';

  @override
  String get lastName => 'Last name';

  @override
  String get email => 'Email';

  @override
  String get phone => 'Phone';

  @override
  String get login => 'Log in';

  @override
  String get register => 'Sign up';

  @override
  String get noAccount => 'Don\'t have an account?';

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String get useDemoAccount => 'Use demo account';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get invalidEmail => 'Enter a valid email';

  @override
  String get invalidPhone => 'Enter a valid phone number';

  @override
  String get passwordTooShort => 'Password must be at least 6 characters';

  @override
  String get passwordsDontMatch => 'Passwords don\'t match';

  @override
  String get usernameNoSpaces => 'Username can\'t contain spaces';

  @override
  String get products => 'Products';

  @override
  String get discover => 'Discover';

  @override
  String get discoverSubtitle => 'Find the best products for you';

  @override
  String get searchHint => 'Search products...';

  @override
  String get allCategories => 'All';

  @override
  String get noSearchResults => 'No products match your search';

  @override
  String get retry => 'Retry';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get addToCart => 'Add to cart';

  @override
  String get addedToCart => 'Added to cart';

  @override
  String get inCart => 'In cart';

  @override
  String get description => 'Description';

  @override
  String reviews(int count) {
    return '$count reviews';
  }

  @override
  String get cart => 'Cart';

  @override
  String get cartEmpty => 'Your cart is empty';

  @override
  String get cartEmptySubtitle => 'Browse products and add what you like';

  @override
  String get browseProducts => 'Browse products';

  @override
  String get total => 'Total';

  @override
  String get saveCart => 'Save cart';

  @override
  String get cartSaved => 'Cart saved successfully';

  @override
  String get clearCart => 'Clear cart';

  @override
  String get clearCartConfirm => 'Remove all products from your cart?';

  @override
  String get removedFromCart => 'Removed from cart';

  @override
  String get undo => 'Undo';

  @override
  String get savedCarts => 'Saved carts';

  @override
  String get noSavedCarts => 'No saved carts yet';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String cartNumber(int id) {
    return 'Cart #$id';
  }

  @override
  String get fromServer => 'From server';

  @override
  String get savedOnDevice => 'Saved';

  @override
  String get loadIntoCart => 'Add all to cart';

  @override
  String get loadedIntoCart => 'Products added to your cart';

  @override
  String get deleteCart => 'Delete cart';

  @override
  String get profile => 'Profile';

  @override
  String get userId => 'User ID';

  @override
  String get address => 'Address';

  @override
  String get language => 'Language';

  @override
  String get languageName => 'English';

  @override
  String get logout => 'Log out';

  @override
  String get logoutConfirm => 'Are you sure you want to log out?';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get notProvided => 'Not provided';

  @override
  String get errorTimeout => 'The connection timed out. Please try again.';

  @override
  String get errorNoConnection =>
      'No internet connection. Please check your network.';

  @override
  String get errorInvalidCredentials => 'Username or password is incorrect.';

  @override
  String get errorUsernameTaken => 'This username is already taken.';

  @override
  String errorServer(String code) {
    return 'Server error ($code). Please try again later.';
  }

  @override
  String get errorUnknown => 'Something went wrong. Please try again.';

  @override
  String hello(String name) {
    return 'Hello, $name 👋';
  }

  @override
  String productsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count products',
      one: '1 product',
      zero: 'No products',
    );
    return '$_temp0';
  }
}

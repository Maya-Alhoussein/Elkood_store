import 'package:elkood_store/core/utils/validators.dart';
import 'package:elkood_store/l10n/app_localizations_en.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final l10n = AppLocalizationsEn();
  final validators = Validators(l10n);

  test('email', () {
    expect(validators.email(''), l10n.fieldRequired);
    expect(validators.email('wrong'), l10n.invalidEmail);
    expect(validators.email('a@b.com'), isNull);
  });

  test('password and confirmation', () {
    expect(validators.password('123'), l10n.passwordTooShort);
    expect(validators.password('123456'), isNull);
    expect(validators.confirmPassword(() => 'abcdef')('abc'),
        l10n.passwordsDontMatch);
  });

  test('username rejects spaces', () {
    expect(validators.username('john doe'), l10n.usernameNoSpaces);
    expect(validators.username('john'), isNull);
  });

  test('phone', () {
    expect(validators.phone('12'), l10n.invalidPhone);
    expect(validators.phone('+963 912 345 678'), isNull);
  });
}

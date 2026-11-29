import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

/// Mirrors the user object returned by `GET /users/{id}`.
@freezed
abstract class User with _$User {
  const User._();

  const factory User({
    required int id,
    required String username,
    required String email,
    @Default(UserName()) UserName name,
    @Default('') String phone,
    @Default(Address()) Address address,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  String get fullName {
    final full = '${name.firstname} ${name.lastname}'.trim();
    return full.isEmpty ? username : full;
  }

  String get initials {
    final parts = fullName.split(' ').where((p) => p.isNotEmpty).toList();
    return parts.take(2).map((p) => p[0].toUpperCase()).join();
  }
}

@freezed
abstract class UserName with _$UserName {
  const factory UserName({
    @Default('') String firstname,
    @Default('') String lastname,
  }) = _UserName;

  factory UserName.fromJson(Map<String, dynamic> json) =>
      _$UserNameFromJson(json);
}

@freezed
abstract class Address with _$Address {
  const Address._();

  const factory Address({
    @Default('') String city,
    @Default('') String street,
    @Default(0) int number,
    @Default('') String zipcode,
  }) = _Address;

  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);

  String get formatted => [
        if (street.isNotEmpty) '$number $street',
        if (city.isNotEmpty) city,
        if (zipcode.isNotEmpty) zipcode,
      ].join(', ');
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_User _$UserFromJson(Map<String, dynamic> json) => _User(
  id: (json['id'] as num).toInt(),
  username: json['username'] as String,
  email: json['email'] as String,
  name: json['name'] == null
      ? const UserName()
      : UserName.fromJson(json['name'] as Map<String, dynamic>),
  phone: json['phone'] as String? ?? '',
  address: json['address'] == null
      ? const Address()
      : Address.fromJson(json['address'] as Map<String, dynamic>),
);

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
  'email': instance.email,
  'name': instance.name.toJson(),
  'phone': instance.phone,
  'address': instance.address.toJson(),
};

_UserName _$UserNameFromJson(Map<String, dynamic> json) => _UserName(
  firstname: json['firstname'] as String? ?? '',
  lastname: json['lastname'] as String? ?? '',
);

Map<String, dynamic> _$UserNameToJson(_UserName instance) => <String, dynamic>{
  'firstname': instance.firstname,
  'lastname': instance.lastname,
};

_Address _$AddressFromJson(Map<String, dynamic> json) => _Address(
  city: json['city'] as String? ?? '',
  street: json['street'] as String? ?? '',
  number: (json['number'] as num?)?.toInt() ?? 0,
  zipcode: json['zipcode'] as String? ?? '',
);

Map<String, dynamic> _$AddressToJson(_Address instance) => <String, dynamic>{
  'city': instance.city,
  'street': instance.street,
  'number': instance.number,
  'zipcode': instance.zipcode,
};

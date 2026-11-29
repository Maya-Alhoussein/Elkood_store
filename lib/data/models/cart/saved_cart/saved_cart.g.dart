// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_cart.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SavedCart _$SavedCartFromJson(Map<String, dynamic> json) => _SavedCart(
  id: (json['id'] as num).toInt(),
  userId: (json['userId'] as num).toInt(),
  date: DateTime.parse(json['date'] as String),
  items: (json['items'] as List<dynamic>)
      .map((e) => CartItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  fromServer: json['fromServer'] as bool? ?? false,
);

Map<String, dynamic> _$SavedCartToJson(_SavedCart instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'date': instance.date.toIso8601String(),
      'items': instance.items.map((e) => e.toJson()).toList(),
      'fromServer': instance.fromServer,
    };

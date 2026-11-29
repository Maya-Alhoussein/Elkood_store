import 'dart:convert';

import 'package:hive_ce/hive.dart';

import 'hive_utils.dart';

/// Thin JSON layer over a `Box<String>`.
///
/// Every value is stored as an encoded JSON string, which keeps the models
/// free of Hive adapters and lets us reuse their `fromJson` / `toJson`.
class LocalStorage {
  LocalStorage(String boxName) : _box = Hive.box<String>(boxName);

  final Box<String> _box;

  String? readString(String key) => HiveUtils.getValue(_box, key);

  Future<void> writeString(String key, String value) =>
      HiveUtils.putValue(_box, key, value);

  Map<String, dynamic>? readJson(String key) {
    final raw = readString(key);
    if (raw == null) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  Future<void> writeJson(String key, Map<String, dynamic> value) =>
      writeString(key, jsonEncode(value));

  List<Map<String, dynamic>> readJsonList(String key) {
    final raw = readString(key);
    if (raw == null) return [];
    return (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
  }

  Future<void> writeJsonList(String key, List<Map<String, dynamic>> value) =>
      writeString(key, jsonEncode(value));

  Future<void> delete(String key) => HiveUtils.deleteValue(_box, key);
}

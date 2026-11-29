import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../storage/local_storage.dart';
import '../storage/storage_keys.dart';

/// Keeps the selected language and persists it between launches.
class LanguageService extends GetxService {
  static const supportedLocales = [Locale('en'), Locale('ar')];

  final LocalStorage _storage = LocalStorage(StorageKeys.sessionBox);

  late final Rx<Locale> locale = Locale(
    _storage.readString(StorageKeys.languageCode) ?? 'en',
  ).obs;

  bool get isArabic => locale.value.languageCode == 'ar';

  Future<void> toggle() async {
    final next = isArabic ? const Locale('en') : const Locale('ar');
    locale.value = next;
    await Get.updateLocale(next);
    await _storage.writeString(StorageKeys.languageCode, next.languageCode);
  }
}

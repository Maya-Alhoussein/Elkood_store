import 'dart:io';

import 'package:hive_ce/hive.dart';
import 'package:path_provider/path_provider.dart';

import 'storage_keys.dart';

/// Initializes Hive in a dedicated folder and opens every box the app needs,
/// so repositories can access them synchronously afterwards.
class HiveInitializer {
  static const String _hiveDirectoryName = 'hive_databases';

  static Future<void> init() async {
    final appDir = await getApplicationSupportDirectory();
    final hiveDir = Directory('${appDir.path}/$_hiveDirectoryName');

    if (!await hiveDir.exists()) {
      await hiveDir.create(recursive: true);
    }

    Hive.init(hiveDir.path);

    await Future.wait([
      Hive.openBox<String>(StorageKeys.sessionBox),
      Hive.openBox<String>(StorageKeys.usersBox),
      Hive.openBox<String>(StorageKeys.cartBox),
      Hive.openBox<String>(StorageKeys.savedCartsBox),
    ]);
  }
}

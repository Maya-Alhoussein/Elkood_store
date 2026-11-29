import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/theme/app_colors.dart';

abstract class AppSnackbar {
  static void success(String message) =>
      _show(message, AppColors.success, Icons.check_circle_rounded);

  static void error(String message) =>
      _show(message, AppColors.error, Icons.error_rounded);

  static void _show(String message, Color color, IconData icon) {
    Get.closeCurrentSnackbar();
    Get.showSnackbar(
      GetSnackBar(
        messageText: Text(
          message,
          style: const TextStyle(color: Colors.white, fontSize: 14),
        ),
        icon: Icon(icon, color: Colors.white),
        backgroundColor: color,
        borderRadius: 12,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
        snackPosition: SnackPosition.TOP,
        animationDuration: const Duration(milliseconds: 350),
      ),
    );
  }
}

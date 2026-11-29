import 'package:flutter/material.dart';

/// App palette: #303841 · #76ABAE · #FF5722 · #EFE8DD
abstract class AppColors {
  // Palette
  static const Color primary = Color(0xFF303841);
  static const Color secondary = Color(0xFF76ABAE);
  static const Color accent = Color(0xFFFF5722);
  static const Color background = Color(0xFFEFE8DD);

  // Derived tones
  static const Color surface = Color(0xFFFBF9F6);
  static const Color textPrimary = primary;
  static const Color textSecondary = Color(0xFF6E747A);
  static const Color border = Color(0xFFDCD3C5);
  static const Color success = secondary;
  static const Color error = Color(0xFFD84315);

  static const LinearGradient brandGradient = LinearGradient(
    colors: [primary, Color(0xFF46606A), secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

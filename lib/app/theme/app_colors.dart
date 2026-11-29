import 'package:flutter/material.dart';

/// App palette: #303841 · #76ABAE · #FF5722 on a clean white background.
abstract class AppColors {
  // Palette
  static const Color primary = Color(0xFF303841);
  static const Color secondary = Color(0xFF76ABAE);
  static const Color accent = Color(0xFFFF5722);

  // Surfaces
  static const Color background = Colors.white;
  static const Color surface = Colors.white;

  /// Soft grey fill for inputs, chips and small controls.
  static const Color surfaceMuted = Color(0xFFF4F5F7);

  // Text & lines
  static const Color textPrimary = primary;
  static const Color textSecondary = Color(0xFF7A8088);
  static const Color border = Color(0xFFECEEF1);
  static const Color success = secondary;
  static const Color star = Color(0xFFFFB400);
  static const Color error = Color(0xFFD84315);

  static const LinearGradient brandGradient = LinearGradient(
    colors: [primary, Color(0xFF46606A), secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Soft elevation used by cards on the white background.
  static List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: primary.withValues(alpha: 0.06),
          blurRadius: 18,
          offset: const Offset(0, 6),
        ),
      ];

  /// Shadow for bars pinned to the bottom of the screen.
  static List<BoxShadow> get barShadow => [
        BoxShadow(
          color: primary.withValues(alpha: 0.08),
          blurRadius: 20,
          offset: const Offset(0, -4),
        ),
      ];

  /// White card with a hairline border and a soft shadow.
  static BoxDecoration card({double radius = 18}) => BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: border),
        boxShadow: cardShadow,
      );
}

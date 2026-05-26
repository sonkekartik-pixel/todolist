import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF7B61FF);
  static const Color secondary = Color(0xFFB8A8FF);
  static const Color midnight = Color(0xFF0F1020);

  static const Color lightBg = Color(0xFFF7F5FA);
  static const Color darkBg = Color(0xFF12131A);

  static const Color success = Color(0xFF8C7CFF);
  static const Color muted = Color(0xFFA1A1B5);
  static const Color border = Color(0xFFECEAF3);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF1A1C26);

  static const Gradient primaryGradient = LinearGradient(
    colors: [Color(0xFF7B61FF), Color(0xFFA58BFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

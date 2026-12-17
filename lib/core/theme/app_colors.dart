import 'package:flutter/material.dart';

class appColors {
  static const Color primary = Color(0xFF6C63FF);
  static const Color secondary = Color(0xFF8E97FD);
  static const Color accent = Color(0xFFA5B4FC);

  static const Color background = Color(0xFFF8F9FF);
  static const Color cardBackground = Colors.white;

  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);

  static const Color border = Color(0xFFE5E7EB);

  static const Color income = Color(0xFF22C55E);
  static const Color expense = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);

  // Dynamic colors helper
  static Color getCardBackground(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? const Color(0xFF1E293B) : Colors.white;
  }

  static Color getTextPrimary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? Colors.white : textPrimary;
  }

  static Color getTextSecondary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? Colors.white70 : textSecondary;
  }
}

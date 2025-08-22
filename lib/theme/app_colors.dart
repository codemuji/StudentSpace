import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primaryBlue = Color(0xFF0A6EBD);
  static const Color primaryGreen = Color(0xFF16A085);

  // Gradient Colors
  static const List<Color> splashGradient = [
    Color(0xFF0A6EBD), // Deep Blue
    Color(0xFF16A085), // Teal Green
  ];

  // Background Colors
  static const Color backgroundColor = Colors.white;
  static const Color surfaceColor = Color(0xFFF5F9FF);

  // Text Colors
  static const Color primaryText = Color(0xFF2C3E50);
  static const Color secondaryText = Color(0xFF7F8C8D);

  // Accent Colors
  static const Color accentColor = Color(0xFF1ABC9C);
  static const Color errorColor = Color(0xFFE74C3C);

  // Private constructor to prevent instantiation
  AppColors._();
}

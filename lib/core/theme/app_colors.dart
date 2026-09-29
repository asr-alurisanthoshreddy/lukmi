import 'package:flutter/material.dart';

class AppColors {
  // Sleek, deep dark background (soft charcoal-black, easy on the eyes)
  static const Color background = Color(0xFF0F0E13);

  // Soft dark surface for cards and elevated panels
  static const Color surface = Color(0xFF1B1A23);

  // Primary crisp text
  static const Color primaryText = Color(0xFFFFFFFF);

  // Subtle muted text
  static const Color mutedText = Color(0xFF918FA4);

  // Softer, sophisticated rose-pink accent
  static const Color pink = Color(0xFFE84A79);

  // Elegant indigo-purple secondary accent
  static const Color purple = Color(0xFF7B5CFF);

  // Smooth, harmonious primary gradient
  static const Gradient primaryGradient = LinearGradient(
    colors: [pink, purple],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Status colors
  static const Color success = Color(0xFF2DD4BF);
  static const Color error = Color(0xFFF87171);

  // Story ring colors
  static const Color storyUnseen = Color(0xFFE84A79);
  static const Color storySeen = Color(0xFF333042);
}

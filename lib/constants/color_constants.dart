import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Colors Constants File
class AppColors {
  // Primary Colors
  static const Color primaryPurple = Color(0xFF9C27B0);
  static const Color primaryPink = Color(0xFFE91E63);
  static const Color primaryBlue = Color(0xFF2196F3);

  // Background Gradient Colors
  static const Color backgroundDark1 = Color(0xFF1a1a2e);
  static const Color backgroundDark2 = Color(0xFF16213e);
  static const Color backgroundDark3 = Color(0xFF0f3460);
  static const Color backgroundDark4 = Color(0xFF533483);

  // Glass Effect Colors
  static const Color glassWhite = Colors.white;
  static const Color glassBorder = Colors.white;
  static const Color glassBackground = Colors.white;

  // Text Colors
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.white;
  static const Color textHint = Colors.white;
  static const Color textError = Colors.red;

  // Button Colors
  static const Color buttonGradientStart = Colors.purple;
  static const Color buttonGradientEnd = Colors.pink;
  static const Color buttonSocialBackground = Colors.white;
  static const Color buttonGoogleAccent = Colors.red;
  static const Color buttonAppleAccent = Colors.black;
  static const Color buttonGitHubAccent = Colors.grey;

  // Form Field Colors
  static const Color fieldBackground = Colors.white;
  static const Color fieldBorder = Colors.white;
  static const Color fieldBorderFocused = Colors.purple;
  static const Color fieldBorderError = Colors.red;
  static const Color fieldIcon = Colors.white;

  // Shadow Colors
  static const Color shadowPurple = Colors.purple;
  static const Color shadowPink = Colors.pink;
  static const Color shadowBlue = Colors.blue;
  static const Color shadowBlack = Colors.black;

  // Success/Error Colors
  static const Color success = Colors.green;
  static const Color error = Colors.red;
  static const Color warning = Colors.orange;

  // Disabled Colors
  static const Color disabled = Colors.grey;

  // Opacity Helpers
  static Color withOpacity(Color color, double opacity) =>
      color.withOpacity(opacity);

  // Gradient Definitions
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      backgroundDark1,
      backgroundDark2,
      backgroundDark3,
      backgroundDark4,
    ],
  );

  static const LinearGradient buttonGradient = LinearGradient(
    colors: [buttonGradientStart, buttonGradientEnd],
  );

  static const LinearGradient iconGradient = LinearGradient(
    colors: [primaryPurple, primaryPink],
  );

  // Radial Gradients for Background Effects
  static RadialGradient purpleRadialGradient = RadialGradient(
    colors: [primaryPurple.withOpacity(0.3), Colors.transparent],
  );

  static RadialGradient pinkRadialGradient = RadialGradient(
    colors: [primaryPink.withOpacity(0.2), Colors.transparent],
  );

  static RadialGradient blueRadialGradient = RadialGradient(
    colors: [primaryBlue.withOpacity(0.2), Colors.transparent],
  );
}

import 'package:flutter/material.dart';

class AppColors {
  // Primary brand color from requirements: 2C3A34
  static const Color primary = Color(0xFF2C3A34);
  static const Color primaryDark = Color(0xFF1E2A24);
  static const Color primaryLight = Color(0xFF3A4A44);

  // Secondary colors derived from primary
  static const Color secondary = Color(0xFF4CAF50);
  static const Color secondaryLight = Color(0xFF81C784);
  static const Color secondaryDark = Color(0xFF388E3C);

  // Neutral colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey100 = Color(0xFFF5F5F5);
  static const Color grey200 = Color(0xFFEEEEEE);
  static const Color grey300 = Color(0xFFE0E0E0);
  static const Color grey400 = Color(0xFFBDBDBD);
  static const Color grey500 = Color(0xFF9E9E9E);
  static const Color grey600 = Color(0xFF757575);
  static const Color grey700 = Color(0xFF616161);
  static const Color grey800 = Color(0xFF424242);
  static const Color grey900 = Color(0xFF212121);

  // Text colors
  static const Color textPrimary = Color(0xFF2C3A34);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFF9E9E9E);
  static const Color textDisabled = Color(0xFFBDBDBD);

  // Background colors
  static const Color background = Color(0xFFFFFFFF);
  static const Color backgroundGrey = Color(0xFFF8F9FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF5F5F5);

  // Status colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);

  // Card and divider colors
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color divider = Color(0xFFE0E0E0);
  static const Color shadow = Color(0x1F000000);

  // Button colors
  static const Color buttonPrimary = primary;
  static const Color buttonSecondary = grey200;
  static const Color buttonDisabled = grey400;

  // Input field colors
  static const Color inputFill = grey100;
  static const Color border = grey300;
  static const Color inputBorder = grey300;
  static const Color inputFocusedBorder = primary;
  static const Color inputErrorBorder = error;

  // Additional colors
  static const Color accent = Color(0xFF9C27B0);

  // Shimmer colors (for loading states)
  static const Color shimmerBase = grey300;
  static const Color shimmerHighlight = grey100;

  // Chat colors
  static const Color chatBubbleUser = primary;
  static const Color chatBubbleOther = grey200;

  // Rating colors
  static const Color ratingStar = Color(0xFFFFC107);
  static const Color ratingStarEmpty = grey300;

  // Gradients
  static const Gradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryDark],
  );

  static const Gradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [secondary, secondaryDark],
  );

  // Medical/Health related colors
  static const Color medicineBlue = Color(0xFF1976D2);
  static const Color medicineGreen = Color(0xFF388E3C);
  static const Color herbalGreen = Color(0xFF689F38);
  static const Color naturalBrown = Color(0xFF8D6E63);

  // Category colors (for different herb categories)
  static const List<Color> categoryColors = [
    Color(0xFF4CAF50), // Green
    Color(0xFF2196F3), // Blue
    Color(0xFF9C27B0), // Purple
    Color(0xFFFF9800), // Orange
    Color(0xFFF44336), // Red
    Color(0xFF795548), // Brown
    Color(0xFF607D8B), // Blue Grey
    Color(0xFFE91E63), // Pink
  ];

  // Get color by index (for categories, tags, etc.)
  static Color getCategoryColor(int index) {
    return categoryColors[index % categoryColors.length];
  }

  // Helper method to create MaterialColor from Color
  static MaterialColor createMaterialColor(Color color) {
    List strengths = <double>[.05];
    Map<int, Color> swatch = <int, Color>{};
    final int r = color.red, g = color.green, b = color.blue;

    for (int i = 1; i < 10; i++) {
      strengths.add(0.1 * i);
    }
    for (double strength in strengths) {
      final double ds = 0.5 - strength;
      swatch[(strength * 1000).round()] = Color.fromRGBO(
        r + ((ds < 0 ? r : (255 - r)) * ds).round(),
        g + ((ds < 0 ? g : (255 - g)) * ds).round(),
        b + ((ds < 0 ? b : (255 - b)) * ds).round(),
        1,
      );
    }
    return MaterialColor(color.value, swatch);
  }
}
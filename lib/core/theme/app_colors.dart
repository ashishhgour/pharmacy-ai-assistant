import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF2E7D32); // Pharmacy Green
  static const Color primaryLight = Color(0xFF4CAF50);
  static const Color primaryDark = Color(0xFF1B5E20);
  static const Color primaryContainer = Color(0xFFC8E6C9);
  
  // Secondary Colors
  static const Color secondary = Color(0xFF1976D2); // Professional Blue
  static const Color secondaryLight = Color(0xFF42A5F5);
  static const Color secondaryDark = Color(0xFF0D47A1);
  static const Color secondaryContainer = Color(0xFFBBDEFB);
  
  // Accent Colors
  static const Color accent = Color(0xFFFF9800); // Warning Orange
  static const Color accentLight = Color(0xFFFFB74D);
  static const Color accentDark = Color(0xFFE65100);
  
  // Success Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color successLight = Color(0xFF81C784);
  static const Color successDark = Color(0xFF388E3C);
  static const Color successContainer = Color(0xFFE8F5E8);
  
  // Error Colors
  static const Color error = Color(0xFFD32F2F);
  static const Color errorLight = Color(0xFFEF5350);
  static const Color errorDark = Color(0xFFC62828);
  static const Color errorContainer = Color(0xFFFFEBEE);
  
  // Warning Colors
  static const Color warning = Color(0xFFFF9800);
  static const Color warningLight = Color(0xFFFFB74D);
  static const Color warningDark = Color(0xFFE65100);
  static const Color warningContainer = Color(0xFFFFF3E0);
  
  // Info Colors
  static const Color info = Color(0xFF2196F3);
  static const Color infoLight = Color(0xFF64B5F6);
  static const Color infoDark = Color(0xFF1976D2);
  static const Color infoContainer = Color(0xFFE3F2FD);
  
  // Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey50 = Color(0xFFFAFAFA);
  static const Color grey100 = Color(0xFFF5F5F5);
  static const Color grey200 = Color(0xFFEEEEEE);
  static const Color grey300 = Color(0xFFE0E0E0);
  static const Color grey400 = Color(0xFFBDBDBD);
  static const Color grey500 = Color(0xFF9E9E9E);
  static const Color grey600 = Color(0xFF757575);
  static const Color grey700 = Color(0xFF616161);
  static const Color grey800 = Color(0xFF424242);
  static const Color grey900 = Color(0xFF212121);
  
  // Surface Colors
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF5F5F5);
  static const Color surfaceContainer = Color(0xFFFAFAFA);
  static const Color surfaceContainerHigh = Color(0xFFF0F0F0);
  static const Color surfaceContainerHighest = Color(0xFFE0E0E0);
  
  // Background Colors
  static const Color background = Color(0xFFFFFFFF);
  static const Color backgroundSecondary = Color(0xFFF8F9FA);
  static const Color backgroundTertiary = Color(0xFFF1F3F4);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textTertiary = Color(0xFF9E9E9E);
  static const Color textDisabled = Color(0xFFBDBDBD);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textOnSecondary = Color(0xFFFFFFFF);
  static const Color textOnSurface = Color(0xFF212121);
  static const Color textOnBackground = Color(0xFF212121);
  
  // Border Colors
  static const Color border = Color(0xFFE0E0E0);
  static const Color borderLight = Color(0xFFF0F0F0);
  static const Color borderDark = Color(0xFFBDBDBD);
  static const Color borderFocus = Color(0xFF1976D2);
  static const Color borderError = Color(0xFFD32F2F);
  static const Color borderSuccess = Color(0xFF4CAF50);
  static const Color borderWarning = Color(0xFFFF9800);
  
  // Shadow Colors
  static const Color shadow = Color(0x1A000000);
  static const Color shadowLight = Color(0x0A000000);
  static const Color shadowDark = Color(0x33000000);
  
  // Overlay Colors
  static const Color overlay = Color(0x80000000);
  static const Color overlayLight = Color(0x40000000);
  static const Color overlayDark = Color(0xCC000000);
  
  // Pharmacy Specific Colors
  static const Color pharmacyGreen = Color(0xFF2E7D32);
  static const Color pharmacyBlue = Color(0xFF1976D2);
  static const Color pharmacyRed = Color(0xFFD32F2F);
  static const Color pharmacyOrange = Color(0xFFFF9800);
  static const Color pharmacyPurple = Color(0xFF7B1FA2);
  
  // Status Colors
  static const Color statusActive = Color(0xFF4CAF50);
  static const Color statusInactive = Color(0xFF9E9E9E);
  static const Color statusPending = Color(0xFFFF9800);
  static const Color statusRejected = Color(0xFFD32F2F);
  static const Color statusCompleted = Color(0xFF2196F3);
  
  // Chat Colors
  static const Color chatUser = Color(0xFF1976D2);
  static const Color chatAssistant = Color(0xFF2E7D32);
  static const Color chatSystem = Color(0xFF9E9E9E);
  static const Color chatError = Color(0xFFD32F2F);
  static const Color chatSuccess = Color(0xFF4CAF50);
  
  // Exam Colors
  static const Color examCorrect = Color(0xFF4CAF50);
  static const Color examIncorrect = Color(0xFFD32F2F);
  static const Color examUnanswered = Color(0xFF9E9E9E);
  static const Color examSelected = Color(0xFF1976D2);
  static const Color examHighlighted = Color(0xFFFFF3E0);
  
  // Drug Information Colors
  static const Color drugGeneric = Color(0xFF2E7D32);
  static const Color drugBrand = Color(0xFF1976D2);
  static const Color drugControlled = Color(0xFFD32F2F);
  static const Color drugOverTheCounter = Color(0xFF4CAF50);
  static const Color drugPrescription = Color(0xFFFF9800);
  
  // Dark Theme Colors
  static const Color darkSurface = Color(0xFF121212);
  static const Color darkSurfaceVariant = Color(0xFF1E1E1E);
  static const Color darkBackground = Color(0xFF000000);
  static const Color darkTextPrimary = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFFB3B3B3);
  static const Color darkTextTertiary = Color(0xFF808080);
  static const Color darkBorder = Color(0xFF333333);
  static const Color darkShadow = Color(0x33000000);
  
  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [secondary, secondaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient successGradient = LinearGradient(
    colors: [success, successLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient errorGradient = LinearGradient(
    colors: [error, errorLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Get color by name
  static Color getColorByName(String name) {
    switch (name.toLowerCase()) {
      case 'primary':
        return primary;
      case 'secondary':
        return secondary;
      case 'accent':
        return accent;
      case 'success':
        return success;
      case 'error':
        return error;
      case 'warning':
        return warning;
      case 'info':
        return info;
      case 'white':
        return white;
      case 'black':
        return black;
      default:
        return primary;
    }
  }
  
  // Get color with opacity
  static Color withOpacity(Color color, double opacity) {
    return color.withOpacity(opacity);
  }
  
  // Get color with alpha
  static Color withAlpha(Color color, int alpha) {
    return color.withAlpha(alpha);
  }
}



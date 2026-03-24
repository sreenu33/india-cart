import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryDark = Color(0xFF534CC0);
  static const Color primaryLight = Color(0xFFE6E5FF);
  
  // Secondary Colors
  static const Color secondary = Color(0xFF34A853);
  static const Color secondaryDark = Color(0xFF2E8646);
  static const Color secondaryLight = Color(0xFFE8F5E9);
  
  // Accent Colors
  static const Color accent = Color(0xFFFF5252);
  static const Color accentDark = Color(0xFFD32F2F);
  static const Color accentLight = Color(0xFFFFEBEE);
  
  // Background Colors
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardBackground = Color(0xFFFFFFFF);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textHint = Color(0xFF999999);
  static const Color textWhite = Color(0xFFFFFFFF);
  
  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFE53935);
  static const Color info = Color(0xFF2196F3);
  
  // Category Colors for Products
  static const Color electronics = Color(0xFF2196F3);
  static const Color jewelery = Color(0xFFFFC107);
  static const Color menClothing = Color(0xFF607D8B);
  static const Color womenClothing = Color(0xFFE91E63);
  
  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [secondary, secondaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Utility Colors
  static const Color shadow = Color(0x20000000);
  static const Color divider = Color(0xFFE0E0E0);
  static const Color overlay = Color(0x80000000);
}
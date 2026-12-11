import 'package:flutter/material.dart';

/// App color palette - Customize these to match your brand
class AppColors {
  // Primary brand color - Change this to your brand color
  static const primary = Color(0xFF4F46E5);
  static const primaryLight = Color(0xFFEEF2FF);
  static const primaryDark = Color(0xFF3730A3);

  // Background colors
  static const background = Color(0xFFF7F8FC);
  static const surface = Colors.white;
  static const surfaceDark = Color(0xFF1E293B);

  // Text colors
  static const textPrimary = Color(0xFF111827);
  static const textSecondary = Color(0xFF6B7280);
  static const textOnPrimary = Colors.white;

  // Semantic colors
  static const success = Color(0xFF10B981);
  static const warning = Color(0xFFF59E0B);
  static const danger = Color(0xFFEF4444);
  static const info = Color(0xFF3B82F6);

  // Grade colors (for SGPA/CGPA display)
  static const gradeO = Color(0xFF10B981); // Outstanding
  static const gradeA = Color(0xFF3B82F6); // Excellent
  static const gradeB = Color(0xFF8B5CF6); // Very Good
  static const gradeC = Color(0xFFF59E0B); // Good
  static const gradeD = Color(0xFFEF4444); // Pass
  static const gradeF = Color(0xFFEF4444); // Fail

  // Dark theme colors
  static const darkBackground = Color(0xFF0F172A);
  static const darkSurface = Color(0xFF1E293B);
  static const darkCard = Color(0xFF1E293B);
}
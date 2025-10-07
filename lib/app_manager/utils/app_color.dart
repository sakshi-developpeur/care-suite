
import 'package:flutter/material.dart';


class AppColor {
  AppColor._();


  // Primary Colors - Modern Blue-Purple Gradient
  static const Color primaryColor = Color(0xFF6366F1); // Indigo-500
  static const Color primaryLight = Color(0xFF818CF8); // Indigo-400
  static const Color primaryDark = Color(0xFF4F46E5); // Indigo-600
  static const Color primaryContainer = Color(0xFFEEF2FF); // Indigo-50

  // Secondary Colors - Warm Orange/Amber
  static const Color secondaryColor = Color(0xFFF59E0B); // Amber-500
  static const Color secondaryLight = Color(0xFFFBBF24); // Amber-400
  static const Color secondaryDark = Color(0xFFD97706); // Amber-600
  static const Color secondaryContainer = Color(0xFFFEFBF0); // Amber-50

  // Accent Colors
  static const Color accentColor = Color(0xFF10B981); // Emerald-500 for success
  static const Color accentLight = Color(0xFF34D399); // Emerald-400
  static const Color accentDark = Color(0xFF059669); // Emerald-600
  static const Color accentContainer = Color(0xFFECFDF5); // Emerald-50

  // Background Colors
  static const Color backgroundColor = Color(0xFFF8FAFC); // Slate-50
  static const Color surfaceColor = Color(0xFFFFFFFF); // White
  static const Color cardColor = Color(0xFFF1F5F9); // Slate-100
  static const Color scaffoldBackground = Color(0xFFF8FAFC); // Slate-50

  // Text Colors
  static const Color textPrimary = Color(0xFF0F172A); // Slate-900
  static const Color textSecondary = Color(0xFF475569); // Slate-600
  static const Color textTertiary = Color(0xFF94A3B8); // Slate-400
  static const Color textHint = Color(0xFFCBD5E1); // Slate-300

  // Status Colors
  static const Color successColor = Color(0xFF10B981); // Emerald-500
  static const Color warningColor = Color(0xFFF59E0B); // Amber-500
  static const Color errorColor = Color(0xFFEF4444); // Red-500
  static const Color infoColor = Color(0xFF3B82F6); // Blue-500

  // Neutral Colors
  static const Color borderColor = Color(0xFFE2E8F0); // Slate-200
  static const Color dividerColor = Color(0xFFCBD5E1); // Slate-300
  static const Color shadowColor = Color(0x1A000000); // Black with 10% opacity
  static const Color disabledColor = Color(0xFF9CA3AF); // Gray-400

  // Dark Theme Colors (for dark mode support)
  static const Color darkBackground = Color(0xFF0F172A); // Slate-900
  static const Color darkSurface = Color(0xFF1E293B); // Slate-800
  static const Color darkCard = Color(0xFF334155); // Slate-700
  static const Color darkTextPrimary = Color(0xFFF8FAFC); // Slate-50
  static const Color darkTextSecondary = Color(0xFFCBD5E1); // Slate-300


  // Subject-specific colors for different academic subjects
  static const Color mathColor = Color(0xFF8B5CF6); // Purple-500
  static const Color scienceColor = Color(0xFF06B6D4); // Cyan-500
  static const Color englishColor = Color(0xFFEC4899); // Pink-500
  static const Color historyColor = Color(0xFFF97316); // Orange-500
  static const Color artColor = Color(0xFF84CC16); // Lime-500
  static const Color peColor = Color(0xFF22C55E); // Green-500
  static const Color musicColor = Color(0xFF8B5CF6); // Violet-500
  static const Color computerColor = Color(0xFF3B82F6); // Blue-500

  // Grade/Performance colors
  static const Color excellentGrade = Color(0xFF10B981); // Emerald-500
  static const Color goodGrade = Color(0xFF3B82F6); // Blue-500
  static const Color averageGrade = Color(0xFFF59E0B); // Amber-500
  static const Color poorGrade = Color(0xFFEF4444); // Red-500
  static const Color failGrade = Color(0xFFDC2626); // Red-600

  // Activity status colors
  static const Color activeStatus = Color(0xFF22C55E); // Green-500
  static const Color pendingStatus = Color(0xFFF59E0B); // Amber-500
  static const Color inactiveStatus = Color(0xFF6B7280); // Gray-500
  static const Color completedStatus = Color(0xFF10B981); // Emerald-500
  static const Color cancelledStatus = Color(0xFFEF4444); // Red-500

  // Priority colors
  static const Color highPriority = Color(0xFFEF4444); // Red-500
  static const Color mediumPriority = Color(0xFFF59E0B); // Amber-500
  static const Color lowPriority = Color(0xFF22C55E); // Green-500

  // Role-based colors
  static const Color adminRole = Color(0xFF7C3AED); // Violet-600
  static const Color teacherRole = Color(0xFF2563EB); // Blue-600
  static const Color studentRole = Color(0xFF059669); // Emerald-600
  static const Color parentRole = Color(0xFFD97706); // Amber-600

  // Attendance colors
  static const Color presentColor = Color(0xFF10B981); // Emerald-500
  static const Color absentColor = Color(0xFFEF4444); // Red-500
  static const Color lateColor = Color(0xFFF59E0B); // Amber-500
  static const Color excusedColor = Color(0xFF6366F1); // Indigo-500

  // Financial colors
  static const Color paidColor = Color(0xFF10B981); // Emerald-500
  static const Color unpaidColor = Color(0xFFEF4444); // Red-500
  static const Color partialColor = Color(0xFFF59E0B); // Amber-500
  static const Color overdueColor = Color(0xFFDC2626); // Red-600

  // Event colors
  static const Color examColor = Color(0xFFDC2626); // Red-600
  static const Color assignmentColor = Color(0xFF2563EB); // Blue-600
  static const Color meetingColor = Color(0xFF7C3AED); // Violet-600
  static const Color holidayColor = Color(0xFF059669); // Emerald-600
  static const Color activityColor = Color(0xFFD97706); // Amber-600

  // Notification colors
  static const Color urgentNotification = Color(0xFFDC2626); // Red-600
  static const Color importantNotification = Color(0xFFF59E0B); // Amber-500
  static const Color infoNotification = Color(0xFF3B82F6); // Blue-500
  static const Color successNotification = Color(0xFF10B981); // Emerald-500

  // Chart colors for analytics
  static const List<Color> chartColors = [
    Color(0xFF6366F1), // Indigo-500
    Color(0xFF10B981), // Emerald-500
    Color(0xFFF59E0B), // Amber-500
    Color(0xFFEF4444), // Red-500
    Color(0xFF8B5CF6), // Purple-500
    Color(0xFF06B6D4), // Cyan-500
    Color(0xFFEC4899), // Pink-500
    Color(0xFF84CC16), // Lime-500
  ];

  // Gradient colors for backgrounds and cards
  static const List<Color> primaryGradient = [
    primaryColor,
    primaryLight,
  ];

  static const List<Color> secondaryGradient = [
    secondaryColor,
    secondaryLight,
  ];

  static const List<Color> successGradient = [
    accentColor,
    accentLight,
  ];

  // Dashboard card colors
  static const Color studentsCard = Color(0xFF3B82F6); // Blue-500
  static const Color teachersCard = Color(0xFF10B981); // Emerald-500
  static const Color classesCard = Color(0xFFF59E0B); // Amber-500
  static const Color eventsCard = Color(0xFFEF4444); // Red-500
  static const Color attendanceCard = Color(0xFF8B5CF6); // Purple-500
  static const Color gradesCard = Color(0xFF06B6D4); // Cyan-500

  // Subject-specific light variants for backgrounds
  static const Color mathLight = Color(0xFFF3F4F6); // Purple-50
  static const Color scienceLight = Color(0xFFF0F9FF); // Cyan-50
  static const Color englishLight = Color(0xFFFDF2F8); // Pink-50
  static const Color historyLight = Color(0xFFFFF7ED); // Orange-50
  static const Color artLight = Color(0xFFF7FEE7); // Lime-50


}





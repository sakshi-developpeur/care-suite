import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: "Montserrat",
      // Color Scheme
      colorScheme: ColorScheme.light(
        primary: AppColor.primaryColor,
        primaryContainer: AppColor.primaryContainer,
        secondary: AppColor.secondaryColor,
        secondaryContainer: AppColor.secondaryContainer,
        tertiary: AppColor.accentColor,
        tertiaryContainer: AppColor.accentContainer,
        surface: AppColor.surfaceColor,
        background: AppColor.backgroundColor,
        error: AppColor.errorColor,
        onPrimary: Colors.white,
        onPrimaryContainer: AppColor.primaryDark,
        onSecondary: Colors.white,
        onSecondaryContainer: AppColor.secondaryDark,
        onTertiary: Colors.white,
        onTertiaryContainer: AppColor.accentDark,
        onSurface: AppColor.textPrimary,
        onBackground: AppColor.textPrimary,
        onError: Colors.white,
        outline: AppColor.borderColor,
        outlineVariant: AppColor.dividerColor,
        shadow: AppColor.shadowColor,
        surfaceTint: AppColor.primaryColor,
      ),

      // Scaffold Background
      scaffoldBackgroundColor: AppColor.scaffoldBackground,

      // App Bar Theme
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColor.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
        iconTheme: IconThemeData(color: Colors.white, size: 24),
        actionsIconTheme: IconThemeData(color: Colors.white, size: 24),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: AppColor.surfaceColor,
        elevation: 2,
        shadowColor: AppColor.shadowColor,
        surfaceTintColor: AppColor.primaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),

      // Elevated Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.primaryColor,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColor.disabledColor,
          disabledForegroundColor: Colors.white70,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 2,
          shadowColor: AppColor.shadowColor,
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),

      // Outlined Button Theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColor.primaryColor,
          side: const BorderSide(color: AppColor.primaryColor, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),

      // Text Button Theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColor.primaryColor,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),

      // Floating Action Button Theme
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColor.secondaryColor,
        foregroundColor: Colors.white,
        elevation: 4,
        // shape: CircleBorder(),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColor.cardColor,
        hintStyle: const TextStyle(color: AppColor.textHint, fontSize: 14),
        labelStyle: const TextStyle(
          color: AppColor.textSecondary,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColor.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColor.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColor.primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColor.errorColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColor.errorColor, width: 2),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColor.disabledColor),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),

      // Checkbox Theme
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColor.primaryLight;
          }
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),

      // Radio Theme
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColor.primaryColor;
          }
          return AppColor.textTertiary;
        }),
      ),

      // Switch Theme
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColor.primaryColor;
          }
          return Colors.white;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColor.primaryLight;
          }
          return AppColor.textHint;
        }),
      ),

      // Slider Theme
      sliderTheme: const SliderThemeData(
        activeTrackColor: AppColor.primaryColor,
        inactiveTrackColor: AppColor.borderColor,
        thumbColor: AppColor.primaryColor,
        overlayColor: Color(0x1A6366F1), // Primary with 10% opacity
        valueIndicatorColor: AppColor.primaryDark,
        valueIndicatorTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),

      // Progress Indicator Theme
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColor.primaryColor,
        linearTrackColor: AppColor.borderColor,
        circularTrackColor: AppColor.borderColor,
      ),

      // Chip Theme
      chipTheme: ChipThemeData(
        backgroundColor: AppColor.cardColor,
        selectedColor: AppColor.primaryContainer,
        disabledColor: AppColor.disabledColor,
        labelStyle: const TextStyle(
          color: AppColor.textPrimary,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        secondaryLabelStyle: const TextStyle(
          color: AppColor.primaryDark,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        side: const BorderSide(color: AppColor.borderColor),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),

      // Bottom Navigation Bar Theme
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColor.surfaceColor,
        selectedItemColor: AppColor.primaryColor,
        unselectedItemColor: AppColor.textTertiary,
        selectedLabelStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        showSelectedLabels: true,
        showUnselectedLabels: true,
      ),

      // Navigation Bar Theme (Material 3)
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColor.surfaceColor,
        indicatorColor: AppColor.primaryContainer,
        surfaceTintColor: AppColor.primaryColor,
        elevation: 3,
        height: 80,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              color: AppColor.primaryColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            );
          }
          return MyTextTheme.mediumBCB;
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: AppColor.primaryColor, size: 24.h);
          }
          return IconThemeData(color: AppColor.textTertiary, size: 24.h);
        }),
      ),

      // Tab Bar Theme
      tabBarTheme: TabBarThemeData(
        labelColor: AppColor.primaryColor,
        unselectedLabelColor: AppColor.textTertiary,
        indicatorColor: AppColor.primaryColor,
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: MyTextTheme.mediumBCB,
        unselectedLabelStyle: MyTextTheme.mediumBCB.copyWith(
          color: AppColor.textTertiary,
        ),
      ),

      // List Tile Theme
      listTileTheme: ListTileThemeData(
        tileColor: AppColor.surfaceColor,
        selectedTileColor: AppColor.primaryContainer,
        iconColor: AppColor.textSecondary,
        selectedColor: AppColor.primaryColor,
        textColor: AppColor.textPrimary,
        titleTextStyle: MyTextTheme.largeBCB,
        subtitleTextStyle: MyTextTheme.mediumBCN,
        contentPadding: AppPaddings.symmetric(h: 16, v: 8),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.all(8)),
      ),

      // Dialog Theme
      dialogTheme: DialogThemeData(
        backgroundColor: AppColor.surfaceColor,
        surfaceTintColor: AppColor.primaryColor,
        elevation: 8,
        shadowColor: AppColor.shadowColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        titleTextStyle: MyTextTheme.veryLarge20,
        contentTextStyle: MyTextTheme.mediumBCB,
      ),

      // Bottom Sheet Theme
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: AppColor.surfaceColor,
        surfaceTintColor: AppColor.primaryColor,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.only(topRight: 20, topLeft: 20),
        ),
        showDragHandle: true,
        dragHandleColor: AppColor.dividerColor,
        dragHandleSize: Size(40, 4),
      ),

      // Snack Bar Theme

      // Divider Theme
      dividerTheme: const DividerThemeData(
        color: AppColor.dividerColor,
        thickness: 1,
        space: 1,
      ),

      // Icon Theme
      iconTheme: IconThemeData(color: AppColor.textSecondary, size: 24.h),

      // Primary Icon Theme
      primaryIconTheme: IconThemeData(color: Colors.white, size: 24.h),

      // Expansion Tile Theme
      expansionTileTheme: ExpansionTileThemeData(
        backgroundColor: AppColor.surfaceColor,
        collapsedBackgroundColor: AppColor.cardColor,
        textColor: AppColor.textPrimary,
        collapsedTextColor: AppColor.textSecondary,
        iconColor: AppColor.primaryColor,
        collapsedIconColor: AppColor.textTertiary,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.all(8)),
        collapsedShape: RoundedRectangleBorder(borderRadius: AppRadius.all(8)),
      ),

      // Drawer Theme
      drawerTheme: DrawerThemeData(
        backgroundColor: AppColor.surfaceColor,
        surfaceTintColor: AppColor.primaryColor,
        elevation: 8,
        shadowColor: AppColor.shadowColor,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.only(topRight: 16, bottomRight: 16),
        ),
        width: 304.w,
      ),

      // Bottom App Bar Theme

      // Segmented Button Theme
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          backgroundColor: AppColor.cardColor,
          foregroundColor: AppColor.textSecondary,
          selectedForegroundColor: AppColor.primaryColor,
          selectedBackgroundColor: AppColor.primaryContainer,
          side: const BorderSide(color: AppColor.borderColor),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: MyTextTheme.mediumBCB,
        ),
      ),
    );
  }
}

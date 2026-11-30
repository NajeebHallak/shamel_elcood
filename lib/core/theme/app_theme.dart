import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:flutter/material.dart';

class AppTheme {
  // ---------------------------------------------------------------------------
  // 💎 1. PALETTE DEFINITION (لوحة الألوان الملكية)
  // ---------------------------------------------------------------------------
  // ☀️ ألوان الثيم النهاري (الزمردي الملكي مع لمسات العاج والذهب)
  static const Color _lightPrimary = Color(0xFF046A38); // أخضر زمردي عميق
  static const Color _lightSecondary = Color(0xFF10B981); // أخضر نعناعي حيوي
  static const Color _lightTertiary = Color(0xFFD97706); // لمسة ذهبية ملكية
  static const Color _lightSurface = Color(0xFFF4F9F6); // خلفية عاجية نقية
  static const Color _lightCardSurface = Color(0xFFFFFFFF); // كروت ناصعة
  static const Color _lightTextPrimary = Color(0xFF0F172A); // نص داكن فخم

  // 🌙 ألوان الثيم الليلي (الزبرجدي المخملي المضيء)
  static const Color _darkPrimary = Color(0xFF34D399); // أخضر زمردي مضيء
  static const Color _darkSecondary = Color(0xFF059669); // زمردي متباين
  static const Color _darkTertiary = Color(0xFFFBBF24); // ذهبي دافئ ناعم
  static const Color _darkSurface = Color(
    0xFF080F0D,
  ); // خلفية مخملية عميقة جداً
  static const Color _darkCardSurface = Color(0xFF121E1A); // كروت بتدرج زبرجدي
  static const Color _darkTextPrimary = Color(0xFFECFDF5); // نص فاتح مريح للعين

  // ---------------------------------------------------------------------------
  // ☀️ LIGHT THEME (الثيم النهاري - الزمردي الساحر)
  // ---------------------------------------------------------------------------
  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _lightPrimary,
      brightness: Brightness.light,
      primary: _lightPrimary,
      onPrimary: Colors.white,
      primaryContainer: const Color(0xFFE6F4ED),
      onPrimaryContainer: const Color(0xFF02381C),
      secondary: _lightSecondary,
      onSecondary: Colors.white,
      tertiary: _lightTertiary,
      onTertiary: Colors.white,
      surface: _lightSurface,
      onSurface: _lightTextPrimary,
      outline: const Color(0xFFCBD5E1),
      outlineVariant: const Color(0xFFE2E8F0),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      primaryColor: _lightPrimary,

      // 🌟 AppBar زجاجي فاخر
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 2,
        shadowColor: colorScheme.primary.withValues(alpha: 0.1),
        centerTitle: true,
        iconTheme: IconThemeData(color: colorScheme.primary),
        actionsIconTheme: IconThemeData(color: colorScheme.primary),
        titleTextStyle: TextStyle(
          color: colorScheme.onSurface,
          fontSize: 20.rSp,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.2,
        ),
      ),

      // 🌟 BottomNavigationBar متناسق كعنصر طافٍ
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: _lightCardSurface,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colorScheme.onSurface.withValues(alpha: 0.4),
        selectedIconTheme: const IconThemeData(size: 26),
        unselectedIconTheme: const IconThemeData(size: 22),
        type: BottomNavigationBarType.fixed,
        elevation: 16,
        selectedLabelStyle: TextStyle(
          fontSize: 12.rSp,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 11.rSp,
          fontWeight: FontWeight.normal,
        ),
      ),

      // 🌟 Cards ثنائية الأبعاد بحواف ناعمة وظلال زمردية
      cardTheme: CardThemeData(
        color: _lightCardSurface,
        elevation: 4,
        shadowColor: colorScheme.primary.withValues(alpha: 0.08),
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.r20),
          side: BorderSide(
            color: colorScheme.primary.withValues(alpha: 0.06),
            width: 1,
          ),
        ),
      ),

      // 🌟 أزرار انسيابية مبهرة (ElevatedButton)
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          elevation: 4,
          shadowColor: colorScheme.primary.withValues(alpha: 0.35),
          padding: EdgeInsets.symmetric(horizontal: 24.rW, vertical: 14.rH),
          shape: RoundedRectangleBorder(borderRadius: AppRadius.kRadiusLarge16),
          textStyle: TextStyle(
            fontSize: 16.rSp,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.3,
          ),
        ),
      ),

      // 🌟 أزرار حدودية أنيقة (OutlinedButton)
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.primary,
          side: BorderSide(color: colorScheme.primary, width: 1.5.rW),
          padding: EdgeInsets.symmetric(horizontal: 20.rW, vertical: 12.rH),
          shape: RoundedRectangleBorder(borderRadius: AppRadius.kRadiusLarge16),
          textStyle: TextStyle(fontSize: 15.rSp, fontWeight: FontWeight.w600),
        ),
      ),

      // 🌟 حقول الإدخال (TextFields)
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _lightCardSurface,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 16.rW,
          vertical: 16.rH,
        ),
        hintStyle: TextStyle(
          color: colorScheme.onSurface.withValues(alpha: 0.4),
          fontSize: 14.rSp,
        ),
        labelStyle: TextStyle(
          color: colorScheme.onSurface.withValues(alpha: 0.7),
          fontSize: 14.rSp,
        ),
        border: OutlineInputBorder(
          borderRadius: AppRadius.kRadiusLarge16,
          borderSide: BorderSide(
            color: colorScheme.primary.withValues(alpha: 0.15),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.kRadiusLarge16,
          borderSide: BorderSide(
            color: colorScheme.primary.withValues(alpha: 0.12),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.kRadiusLarge16,
          borderSide: BorderSide(color: colorScheme.primary, width: 2.rW),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppRadius.kRadiusLarge16,
          borderSide: BorderSide(color: colorScheme.error, width: 1.2.rW),
        ),
      ),

      // 🌟 النوافذ المنبثقة والـ Bottom Sheets
      dialogTheme: DialogThemeData(
        backgroundColor: _lightCardSurface,
        elevation: 10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.r20),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: _lightCardSurface,
        elevation: 12,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.r20),
          ),
        ),
      ),

      // 🌟 المفاتيح والتحكم (Switches & Checkboxes)
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return Colors.white;
          return colorScheme.onSurface.withValues(alpha: 0.5);
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return colorScheme.primary;
          return colorScheme.primary.withValues(alpha: 0.1);
        }),
      ),

      // 🌟 الفواصل (Dividers)
      dividerTheme: DividerThemeData(
        color: colorScheme.primary.withValues(alpha: 0.08),
        thickness: 1,
        space: 1,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 🌙 DARK THEME (الثيم الليلي - الزبرجدي المخملي الساحر)
  // ---------------------------------------------------------------------------
  static ThemeData get darkTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _darkPrimary,
      brightness: Brightness.dark,
      primary: _darkPrimary,
      onPrimary: const Color(0xFF022C22),
      primaryContainer: const Color(0xFF064E3B),
      onPrimaryContainer: const Color(0xFFA7F3D0),
      secondary: _darkSecondary,
      onSecondary: Colors.white,
      tertiary: _darkTertiary,
      onTertiary: const Color(0xFF451A03),
      surface: _darkSurface,
      onSurface: _darkTextPrimary,
      outline: const Color(0xFF334155),
      outlineVariant: const Color(0xFF1E293B),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      primaryColor: _darkPrimary,

      // 🌟 AppBar ليلي غامض وفاخر
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 3,
        shadowColor: Colors.black.withValues(alpha: 0.5),
        centerTitle: true,
        iconTheme: IconThemeData(color: colorScheme.primary),
        actionsIconTheme: IconThemeData(color: colorScheme.primary),
        titleTextStyle: TextStyle(
          color: colorScheme.onSurface,
          fontSize: 20.rSp,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.2,
        ),
      ),

      // 🌟 BottomNavigationBar في الظلام بأسلوب متوهج
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: const Color(0xFF0B1613),
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colorScheme.onSurface.withValues(alpha: 0.35),
        selectedIconTheme: const IconThemeData(size: 26),
        unselectedIconTheme: const IconThemeData(size: 22),
        type: BottomNavigationBarType.fixed,
        elevation: 16,
        selectedLabelStyle: TextStyle(
          fontSize: 12.rSp,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 11.rSp,
          fontWeight: FontWeight.normal,
        ),
      ),

      // 🌟 Cards ليلية مخملية بحدود مضيئة ناعمة
      cardTheme: CardThemeData(
        color: _darkCardSurface,
        elevation: 6,
        shadowColor: Colors.black.withValues(alpha: 0.4),
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.r20),
          side: BorderSide(
            color: colorScheme.primary.withValues(alpha: 0.15),
            width: 1,
          ),
        ),
      ),

      // 🌟 أزرار ليلية متوهجة (ElevatedButton)
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          elevation: 5,
          shadowColor: colorScheme.primary.withValues(alpha: 0.3),
          padding: EdgeInsets.symmetric(horizontal: 24.rW, vertical: 14.rH),
          shape: RoundedRectangleBorder(borderRadius: AppRadius.kRadiusLarge16),
          textStyle: TextStyle(
            fontSize: 16.rSp,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.3,
          ),
        ),
      ),

      // 🌟 أزرار حدودية ليلية (OutlinedButton)
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.primary,
          side: BorderSide(color: colorScheme.primary, width: 1.5.rW),
          padding: EdgeInsets.symmetric(horizontal: 20.rW, vertical: 12.rH),
          shape: RoundedRectangleBorder(borderRadius: AppRadius.kRadiusLarge16),
          textStyle: TextStyle(fontSize: 15.rSp, fontWeight: FontWeight.w600),
        ),
      ),

      // 🌟 حقول الإدخال الليلية (TextFields)
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF162520),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 16.rW,
          vertical: 16.rH,
        ),
        hintStyle: TextStyle(
          color: colorScheme.onSurface.withValues(alpha: 0.35),
          fontSize: 14.rSp,
        ),
        labelStyle: TextStyle(
          color: colorScheme.onSurface.withValues(alpha: 0.7),
          fontSize: 14.rSp,
        ),
        border: OutlineInputBorder(
          borderRadius: AppRadius.kRadiusLarge16,
          borderSide: BorderSide(
            color: colorScheme.primary.withValues(alpha: 0.2),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.kRadiusLarge16,
          borderSide: BorderSide(
            color: colorScheme.primary.withValues(alpha: 0.15),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.kRadiusLarge16,
          borderSide: BorderSide(color: colorScheme.primary, width: 2.rW),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppRadius.kRadiusLarge16,
          borderSide: BorderSide(color: colorScheme.error, width: 1.2.rW),
        ),
      ),

      // 🌟 النوافذ المنبثقة الليلية
      dialogTheme: DialogThemeData(
        backgroundColor: _darkCardSurface,
        elevation: 12,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.r20),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: _darkCardSurface,
        elevation: 16,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.r20),
          ),
        ),
      ),

      // 🌟 المفاتيح والتحكم (Switches)
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected))
            return colorScheme.onPrimary;
          return colorScheme.onSurface.withValues(alpha: 0.4);
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return colorScheme.primary;
          return const Color(0xFF1E2E28);
        }),
      ),

      // 🌟 الفواصل (Dividers)
      dividerTheme: DividerThemeData(
        color: colorScheme.primary.withValues(alpha: 0.12),
        thickness: 1,
        space: 1,
      ),
    );
  }
}

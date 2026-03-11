import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────────
// SkillBid App Theme
// Two themes — light (default) and dark (high-contrast).
// Usage in main.dart:
//   theme: AppTheme.light(),
//   darkTheme: AppTheme.dark(),
//   themeMode: ThemeMode.system,
// ─────────────────────────────────────────────────────────────────

abstract final class AppTheme {
  // ── Teal brand accent — same in both themes, vibrant on both ──
  static const Color teal = Color(0xFF0D9488);
  static const Color tealLight = Color(0xFF14B8A6);

  // ── Light palette ──
  static const Color _lightBg = Color(0xFFFAFAFA);
  static const Color _lightSurface = Color(0xFFFFFFFF);
  static const Color _lightOnSurface = Color(0xFF1A1A2E);
  static const Color _lightSecondary = Color(0xFF6B7280);
  static const Color _lightBorder = Color(0xFFE5E7EB);
  static const Color _lightSubtle = Color(0xFFF3F4F6);

  // ── Dark high-contrast palette ──
  static const Color _darkBg = Color(0xFF08080F);
  static const Color _darkSurface = Color(0xFF111120);
  static const Color _darkElevated = Color(0xFF1A1A2E);
  static const Color _darkOnSurface = Color(0xFFEEEEFF);
  static const Color _darkSecondary = Color(0xFF8888A8);
  static const Color _darkBorder = Color(0xFF2A2A40);
  static const Color _darkSubtle = Color(0xFF1A1A2E);

  static ThemeData light() {
    const cs = ColorScheme.light(
      primary: teal,
      secondary: tealLight,
      surface: _lightSurface,
      onSurface: _lightOnSurface,
      outline: _lightBorder,
      outlineVariant: _lightSubtle,
    );
    return _base(cs, _lightBg);
  }

  static ThemeData dark() {
    const cs = ColorScheme.dark(
      primary: tealLight,
      secondary: teal,
      surface: _darkSurface,
      onSurface: _darkOnSurface,
      outline: _darkBorder,
      outlineVariant: _darkSubtle,
    );
    return _base(cs, _darkBg);
  }

  static ThemeData _base(ColorScheme cs, Color scaffoldBg) {
    return ThemeData(
      colorScheme: cs,
      useMaterial3: true,
      scaffoldBackgroundColor: scaffoldBg,
      appBarTheme: AppBarTheme(
        backgroundColor: cs.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: cs.onSurface),
        titleTextStyle: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: cs.onSurface,
          letterSpacing: 0,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: cs.surface,
        selectedItemColor: teal,
        unselectedItemColor: cs.brightness == Brightness.dark
            ? const Color(0xFF555570)
            : Colors.grey.shade400,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: cs.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      dividerTheme: DividerThemeData(color: cs.outline, space: 1),
      textTheme: TextTheme(
        headlineLarge: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
          color: cs.onSurface,
        ),
        headlineMedium: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
          color: cs.onSurface,
        ),
        titleLarge: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: cs.onSurface,
        ),
        bodyLarge: TextStyle(
          fontSize: 15,
          color: cs.onSurface,
        ),
        bodyMedium: TextStyle(
          fontSize: 13,
          color: cs.brightness == Brightness.dark ? _darkSecondary : _lightSecondary,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// BuildContext extension — shorthand for theme-aware colors
//
// Usage: context.surface, context.onSurface, etc.
// ─────────────────────────────────────────────────────────────────
extension AppColors on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  // Page/scaffold background
  Color get bg =>
      isDark ? const Color(0xFF08080F) : const Color(0xFFFAFAFA);

  // Card & sheet surfaces
  Color get surface =>
      isDark ? const Color(0xFF111120) : Colors.white;

  // Slightly elevated surface (nav bars, bottom sheets header)
  Color get elevated =>
      isDark ? const Color(0xFF1A1A2E) : Colors.white;

  // Primary text
  Color get onSurface =>
      isDark ? const Color(0xFFEEEEFF) : const Color(0xFF1A1A2E);

  // Secondary / muted text
  Color get secondary =>
      isDark ? const Color(0xFF8888A8) : Colors.grey.shade500;

  // Tertiary / very muted text
  Color get tertiary =>
      isDark ? const Color(0xFF666688) : Colors.grey.shade400;

  // Dividers & borders
  Color get border =>
      isDark ? const Color(0xFF2A2A40) : Colors.grey.shade200;

  // Subtle fill backgrounds (search bars, tags)
  Color get subtle =>
      isDark ? const Color(0xFF1A1A2E) : Colors.grey.shade100;

  // Shadow — more opaque in dark mode so cards are visible
  Color get shadow => Colors.black.withAlpha(isDark ? 50 : 8);

  // Teal brand color (same in both modes)
  Color get teal => const Color(0xFF0D9488);
  Color get tealLight => const Color(0xFF14B8A6);
}

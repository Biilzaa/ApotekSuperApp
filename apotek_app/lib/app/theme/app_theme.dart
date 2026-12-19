import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_tokens.dart';

/// Konfigurasi tema Material 3 kustom Mode Terang Bento Taktil Apotek SuperApp.
///
/// Mengikuti `DESIGN.md` sepenuhnya: kanvas kertas hangat `#FDFDFB`, panel
/// putih bersih `#FFFFFF` dengan garis tepi tinta `#18181B`, tombol utama
/// hijau mint `#A7F3D0` berteks `#18181B` kontras tinggi (`13.6:1`), serta
/// tipografi `Plus Jakarta Sans` yang memiliki fallback aman di `flutter test`.
class AppTheme {
  AppTheme._();

  static const String fallbackFontFamily = 'Segoe UI';
  static const List<String> _fontFallbacks = <String>[
    'Segoe UI',
    'Roboto',
    'sans-serif',
  ];

  /// Mendeteksi apakah kode sedang berjalan di dalam proses `flutter test`
  /// agar tidak memicu permintaan HTTP unduh font saat pengujian widget.
  static bool get isFlutterTestEnvironment {
    if (kIsWeb) return false;
    try {
      return Platform.environment.containsKey('FLUTTER_TEST');
    } on Object {
      return false;
    }
  }

  /// Membangun [ThemeData] Mode Terang Bento Taktil untuk tablet kasir & HP pemilik.
  static ThemeData lightTheme({bool? useGoogleFonts}) {
    final enableGoogleFonts = useGoogleFonts ?? !isFlutterTestEnvironment;
    if (!enableGoogleFonts) {
      GoogleFonts.config.allowRuntimeFetching = false;
    }

    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppTokens.primary,
      onPrimary: Colors.white,
      primaryContainer: AppTokens.mint,
      onPrimaryContainer: AppTokens.ink,
      secondary: AppTokens.cobalt,
      onSecondary: Colors.white,
      secondaryContainer: AppTokens.sky,
      onSecondaryContainer: AppTokens.ink,
      tertiary: AppTokens.amber,
      onTertiary: Colors.white,
      tertiaryContainer: AppTokens.butter,
      onTertiaryContainer: AppTokens.ink,
      error: AppTokens.danger,
      onError: Colors.white,
      errorContainer: AppTokens.roseSoft,
      onErrorContainer: AppTokens.dangerText,
      surface: AppTokens.surface,
      onSurface: AppTokens.ink,
      onSurfaceVariant: AppTokens.inkMuted,
      outline: AppTokens.ink,
      outlineVariant: AppTokens.borderSubtle,
      shadow: AppTokens.ink,
      scrim: Color(0x6618181B),
      inverseSurface: AppTokens.surfaceDark,
      onInverseSurface: AppTokens.textOnDark,
      inversePrimary: AppTokens.mint,
      surfaceTint: Colors.transparent,
    );

    final textTheme = _buildTextTheme(enableGoogleFonts: enableGoogleFonts);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppTokens.paper,
      canvasColor: AppTokens.paper,
      dividerColor: AppTokens.borderSubtle,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AppTokens.surface,
        foregroundColor: AppTokens.ink,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w800,
          color: AppTokens.ink,
        ),
        iconTheme: const IconThemeData(
          color: AppTokens.ink,
          size: 22,
        ),
      ),
      cardTheme: const CardThemeData(
        color: AppTokens.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: AppTokens.cardBorderRadius,
          side: BorderSide(
            color: AppTokens.ink,
            width: AppTokens.tactileBorderWidth,
          ),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppTokens.borderSubtle,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return AppTokens.canvasSubtle;
          }
          return AppTokens.surface;
        }),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(
          color: AppTokens.textMuted,
          fontWeight: FontWeight.w500,
        ),
        labelStyle: textTheme.bodyMedium?.copyWith(
          color: AppTokens.inkMuted,
          fontWeight: FontWeight.w600,
        ),
        floatingLabelStyle: textTheme.labelLarge?.copyWith(
          color: AppTokens.primary,
          fontWeight: FontWeight.w700,
        ),
        helperStyle: textTheme.bodySmall?.copyWith(
          color: AppTokens.inkMuted,
        ),
        errorStyle: textTheme.bodySmall?.copyWith(
          color: AppTokens.dangerText,
          fontWeight: FontWeight.w700,
        ),
        prefixIconColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.focused)) {
            return AppTokens.primary;
          }
          return AppTokens.ink;
        }),
        suffixIconColor: AppTokens.inkMuted,
        enabledBorder: const OutlineInputBorder(
          borderRadius: AppTokens.controlBorderRadius,
          borderSide: BorderSide(
            color: AppTokens.ink,
            width: 1.5,
          ),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: AppTokens.controlBorderRadius,
          borderSide: BorderSide(
            color: AppTokens.primary,
            width: 2.2,
          ),
        ),
        errorBorder: const OutlineInputBorder(
          borderRadius: AppTokens.controlBorderRadius,
          borderSide: BorderSide(
            color: AppTokens.danger,
            width: AppTokens.tactileBorderWidth,
          ),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderRadius: AppTokens.controlBorderRadius,
          borderSide: BorderSide(
            color: AppTokens.danger,
            width: 2.2,
          ),
        ),
        disabledBorder: const OutlineInputBorder(
          borderRadius: AppTokens.controlBorderRadius,
          borderSide: BorderSide(
            color: AppTokens.borderSubtle,
            width: 1.2,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll<Size>(
            Size(64, AppTokens.minTouchTarget),
          ),
          padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
            EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          ),
          elevation: const WidgetStatePropertyAll<double>(0),
          textStyle: WidgetStatePropertyAll<TextStyle>(
            (textTheme.labelLarge ?? const TextStyle(fontSize: 14)).copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: 0.05,
            ),
          ),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return AppTokens.textMuted;
            }
            return AppTokens.ink;
          }),
          iconColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return AppTokens.textMuted;
            }
            return AppTokens.ink;
          }),
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return AppTokens.canvasSubtle;
            }
            if (states.contains(WidgetState.pressed)) {
              return const Color(0xFF6EE7B7);
            }
            if (states.contains(WidgetState.hovered)) {
              return const Color(0xFF86EFAC);
            }
            return AppTokens.mint;
          }),
          side: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.focused)) {
              return const BorderSide(color: AppTokens.primary, width: 2.4);
            }
            if (states.contains(WidgetState.disabled)) {
              return const BorderSide(color: AppTokens.borderStrong, width: 1.4);
            }
            return const BorderSide(
              color: AppTokens.ink,
              width: AppTokens.tactileBorderWidth,
            );
          }),
          shape: const WidgetStatePropertyAll<OutlinedBorder>(
            RoundedRectangleBorder(
              borderRadius: AppTokens.controlBorderRadius,
            ),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll<Size>(
            Size(64, AppTokens.minTouchTarget),
          ),
          padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
            EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          ),
          elevation: const WidgetStatePropertyAll<double>(0),
          textStyle: WidgetStatePropertyAll<TextStyle>(
            (textTheme.labelLarge ?? const TextStyle(fontSize: 14)).copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return AppTokens.canvasSubtle;
            }
            if (states.contains(WidgetState.pressed)) {
              return AppTokens.canvasSubtle;
            }
            if (states.contains(WidgetState.hovered)) {
              return AppTokens.paper;
            }
            return AppTokens.surface;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return AppTokens.textMuted;
            }
            return AppTokens.ink;
          }),
          iconColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return AppTokens.textMuted;
            }
            return AppTokens.ink;
          }),
          side: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.focused)) {
              return const BorderSide(color: AppTokens.primary, width: 2.4);
            }
            if (states.contains(WidgetState.disabled)) {
              return const BorderSide(color: AppTokens.borderStrong, width: 1.2);
            }
            return const BorderSide(
              color: AppTokens.ink,
              width: AppTokens.tactileBorderWidth,
            );
          }),
          shape: const WidgetStatePropertyAll<OutlinedBorder>(
            RoundedRectangleBorder(
              borderRadius: AppTokens.controlBorderRadius,
            ),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(48, AppTokens.minTouchTarget),
          foregroundColor: AppTokens.primary,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          textStyle: (textTheme.labelLarge ?? const TextStyle(fontSize: 14))
              .copyWith(fontWeight: FontWeight.w700),
          shape: const RoundedRectangleBorder(
            borderRadius: AppTokens.controlBorderRadius,
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size(
            AppTokens.minTouchTarget,
            AppTokens.minTouchTarget,
          ),
          foregroundColor: AppTokens.ink,
          shape: const RoundedRectangleBorder(
            borderRadius: AppTokens.controlBorderRadius,
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppTokens.surface,
        selectedColor: AppTokens.sky,
        disabledColor: AppTokens.canvasSubtle,
        secondarySelectedColor: AppTokens.sky,
        checkmarkColor: AppTokens.ink,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        pressElevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        labelStyle: (textTheme.labelLarge ?? const TextStyle(fontSize: 13))
            .copyWith(
              color: AppTokens.ink,
              fontWeight: FontWeight.w700,
            ),
        secondaryLabelStyle:
            (textTheme.labelLarge ?? const TextStyle(fontSize: 13)).copyWith(
              color: AppTokens.ink,
              fontWeight: FontWeight.w800,
            ),
        side: WidgetStateBorderSide.resolveWith((states) {
          if (states.contains(WidgetState.focused)) {
            return const BorderSide(color: AppTokens.primary, width: 2.2);
          }
          if (states.contains(WidgetState.disabled)) {
            return const BorderSide(color: AppTokens.borderSubtle, width: 1.2);
          }
          return const BorderSide(
            color: AppTokens.ink,
            width: 1.6,
          );
        }),
        shape: const StadiumBorder(),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppTokens.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w800,
          color: AppTokens.ink,
        ),
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: AppTokens.inkMuted,
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: AppTokens.cardBorderRadius,
          side: BorderSide(
            color: AppTokens.ink,
            width: AppTokens.tactileBorderWidth,
          ),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppTokens.surface,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: AppTokens.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppTokens.cardRadius),
          ),
          side: BorderSide(
            color: AppTokens.ink,
            width: AppTokens.tactileBorderWidth,
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppTokens.ink,
        elevation: 0,
        contentTextStyle: (textTheme.bodyMedium ?? const TextStyle(fontSize: 14))
            .copyWith(
              color: AppTokens.textOnDark,
              fontWeight: FontWeight.w600,
            ),
        actionTextColor: AppTokens.mint,
        shape: const RoundedRectangleBorder(
          borderRadius: AppTokens.controlBorderRadius,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppTokens.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: AppTokens.sky,
        height: 68,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return (textTheme.labelSmall ?? const TextStyle(fontSize: 12))
              .copyWith(
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                color: isSelected ? AppTokens.ink : AppTokens.inkMuted,
              );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: isSelected ? AppTokens.ink : AppTokens.inkMuted,
            size: 22,
          );
        }),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: AppTokens.surface,
        indicatorColor: AppTokens.sky,
        selectedIconTheme: const IconThemeData(
          color: AppTokens.ink,
          size: 22,
        ),
        unselectedIconTheme: const IconThemeData(
          color: AppTokens.inkMuted,
          size: 22,
        ),
        selectedLabelTextStyle:
            (textTheme.labelMedium ?? const TextStyle(fontSize: 13)).copyWith(
              color: AppTokens.ink,
              fontWeight: FontWeight.w800,
            ),
        unselectedLabelTextStyle:
            (textTheme.labelMedium ?? const TextStyle(fontSize: 13)).copyWith(
              color: AppTokens.inkMuted,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }

  static TextTheme _buildTextTheme({required bool enableGoogleFonts}) {
    const base = TextTheme(
      displayLarge: TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.w800,
        height: 1.18,
        letterSpacing: -0.8,
        color: AppTokens.ink,
      ),
      displayMedium: TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.w800,
        height: 1.2,
        letterSpacing: -0.6,
        color: AppTokens.ink,
      ),
      displaySmall: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.w800,
        height: 1.22,
        letterSpacing: -0.4,
        color: AppTokens.ink,
      ),
      headlineLarge: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w800,
        height: 1.25,
        letterSpacing: -0.3,
        color: AppTokens.ink,
      ),
      headlineMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w800,
        height: 1.3,
        letterSpacing: -0.2,
        color: AppTokens.ink,
      ),
      headlineSmall: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        height: 1.32,
        letterSpacing: -0.15,
        color: AppTokens.ink,
      ),
      titleLarge: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w800,
        height: 1.32,
        color: AppTokens.ink,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        height: 1.38,
        color: AppTokens.ink,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        height: 1.4,
        color: AppTokens.ink,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        height: 1.48,
        color: AppTokens.ink,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 1.45,
        color: AppTokens.ink,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 1.42,
        color: AppTokens.inkMuted,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        height: 1.3,
        color: AppTokens.ink,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: AppTokens.inkMuted,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        height: 1.28,
        letterSpacing: 0.15,
        color: AppTokens.inkMuted,
      ),
    );

    if (!enableGoogleFonts) {
      return base.apply(
        fontFamily: fallbackFontFamily,
        fontFamilyFallback: _fontFallbacks,
      );
    }

    try {
      return GoogleFonts.plusJakartaSansTextTheme(base).apply(
        fontFamilyFallback: _fontFallbacks,
      );
    } on Object {
      return base.apply(
        fontFamily: fallbackFontFamily,
        fontFamilyFallback: _fontFallbacks,
      );
    }
  }
}

import 'package:material_ui/material_ui.dart';

@immutable
class NovaColors extends ThemeExtension<NovaColors> {
  const NovaColors();
  static const background = Color(0xFF080F19);
  static const backgroundSecondary = Color(0xFF0C1622);
  static const surface = Color(0xFF132130);
  static const elevated = Color(0xFF192A3A);
  static const border = Color(0xFF26394A);
  static const emerald = Color(0xFF00E89D);
  static const bright = Color(0xFF00FFAA);
  static const emeraldDark = Color(0xFF007D59);
  static const cyan = Color(0xFF38BDF8);
  static const purple = Color(0xFFA78BFA);
  static const text = Color(0xFFF8FAFC);
  static const textSecondary = Color(0xFFB8C9D9);
  static const muted = Color(0xFF64748B);
  static const expense = Color(0xFFFF626B);
  static const warning = Color(0xFFFBBF24);

  @override
  NovaColors copyWith() => const NovaColors();
  @override
  NovaColors lerp(ThemeExtension<NovaColors>? other, double t) =>
      const NovaColors();
}

class NovaTheme {
  static const cardRadius = 22.0;
  static const smallRadius = 16.0;
  static const pagePadding = 16.0;
  static const cardPadding = 16.0;
  static const cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF17283A), Color(0xFF0D1928)],
  );
  static const heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF105846), Color(0xFF08242B), Color(0xFF071922)],
  );
  static const actionGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF00EBA0), Color(0xFF00A971)],
  );

  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: NovaColors.background,
      colorScheme: const ColorScheme.dark(
        primary: NovaColors.emerald,
        surface: NovaColors.surface,
        onSurface: NovaColors.text,
        error: NovaColors.expense,
      ),
      fontFamily: 'Inter',
      extensions: const [NovaColors()],
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: NovaColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(smallRadius),
          borderSide: const BorderSide(color: NovaColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(smallRadius),
          borderSide: const BorderSide(color: NovaColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(smallRadius),
          borderSide: const BorderSide(color: NovaColors.emerald),
        ),
        labelStyle: const TextStyle(color: NovaColors.textSecondary),
      ),
    );
  }
}

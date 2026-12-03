import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppColors {
  // Background & Surface (selaras dengan Home Dashboard)
  static const Color background = Color(0xFF141414);
  static const Color surfaceInput = Color(0xFF0B0C0E);
  static const Color surfaceNav = Color(0xFF181A20);
  static const Color surfaceCardStart = Color(0xFF333333);
  static const Color surfaceCardEnd = Color(0xFF141414);
  static const Color border = Color(0xFF27272A);

  // Primary Brand
  static const Color primaryBlue = Color(0xFF1759E6);
  static const Color accentBlue = Color(0xFF3B82F6);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFA1A1AA);
  static const Color textMuted = Color(0xFF71717A);

  // Status
  static const Color statusIdeal = Color(0xFF22C55E);
  static const Color statusWatch = Color(0xFFF59E0B);
  static const Color statusUnchecked = Color(0xFFEF4444);

  // Gradasi Kartu Matte (Bento & Overview)
  static const LinearGradient matteCardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [surfaceCardStart, surfaceCardEnd],
  );

  // Gradasi Biru Utama (Tombol Aksi, Chip Aktif, Bento Highlight)
  static const LinearGradient primaryBlueGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryBlue, accentBlue],
  );
}

@immutable
class AppGradients extends ThemeExtension<AppGradients> {
  const AppGradients({
    required this.primaryBlue,
    required this.matteCard,
    required this.primaryGlow,
  });

  final LinearGradient primaryBlue;
  final LinearGradient matteCard;
  final List<BoxShadow> primaryGlow;

  static const AppGradients dark = AppGradients(
    primaryBlue: AppColors.primaryBlueGradient,
    matteCard: AppColors.matteCardGradient,
    primaryGlow: [
      BoxShadow(color: Color(0x661759E6), blurRadius: 18, offset: Offset(0, 6)),
    ],
  );

  @override
  AppGradients copyWith({
    LinearGradient? primaryBlue,
    LinearGradient? matteCard,
    List<BoxShadow>? primaryGlow,
  }) {
    return AppGradients(
      primaryBlue: primaryBlue ?? this.primaryBlue,
      matteCard: matteCard ?? this.matteCard,
      primaryGlow: primaryGlow ?? this.primaryGlow,
    );
  }

  @override
  AppGradients lerp(ThemeExtension<AppGradients>? other, double t) {
    if (other is! AppGradients) return this;
    return AppGradients(
      primaryBlue:
          LinearGradient.lerp(primaryBlue, other.primaryBlue, t) ?? primaryBlue,
      matteCard:
          LinearGradient.lerp(matteCard, other.matteCard, t) ?? matteCard,
      primaryGlow:
          BoxShadow.lerpList(primaryGlow, other.primaryGlow, t) ?? primaryGlow,
    );
  }
}

extension AppGradientsContextX on BuildContext {
  AppGradients get gradients =>
      Theme.of(this).extension<AppGradients>() ?? AppGradients.dark;
}

abstract final class AppTheme {
  static ThemeData get darkTheme {
    final baseTheme = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.primaryBlue,
      fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryBlue,
        onPrimary: AppColors.textPrimary,
        secondary: AppColors.accentBlue,
        onSecondary: AppColors.textPrimary,
        surface: AppColors.surfaceNav,
        onSurface: AppColors.textPrimary,
        onSurfaceVariant: AppColors.textSecondary,
        surfaceContainerHighest: AppColors.surfaceCardStart,
        outline: AppColors.border,
        outlineVariant: AppColors.border,
        error: AppColors.statusUnchecked,
        onError: AppColors.textPrimary,
      ),
    );

    return baseTheme.copyWith(
      extensions: const [AppGradients.dark],
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: AppColors.surfaceNav,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceInput,
        hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 14),
        labelStyle: const TextStyle(color: AppColors.textSecondary),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: AppColors.primaryBlue,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.statusUnchecked),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surfaceNav,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.border),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.surfaceNav,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        dragHandleColor: AppColors.border,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.surfaceNav,
        contentTextStyle: const TextStyle(color: AppColors.textPrimary),
        actionTextColor: AppColors.accentBlue,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.border),
        ),
      ),
    );
  }
}

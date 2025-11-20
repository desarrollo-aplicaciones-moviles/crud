import 'package:flutter/material.dart';

/// Colores personalizados para la aplicación
class AppColors {
  // Colores principales
  static const Color primary = Color(0xFF2C3E50);
  static const Color primaryLight = Color(0xFF34495E);
  static const Color primaryDark = Color(0xFF1A252F);

  // Colores secundarios
  static const Color secondary = Color(0xFF3498DB);
  static const Color secondaryLight = Color(0xFF5DADE2);
  static const Color secondaryDark = Color(0xFF2471A3);

  // Colores de estado
  static const Color success = Color(0xFF27AE60);
  static const Color error = Color(0xFFE74C3C);
  static const Color warning = Color(0xFFF39C12);
  static const Color info = Color(0xFF3498DB);

  // Colores neutros
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color lightGray = Color(0xFFF5F5F5);
  static const Color mediumGray = Color(0xFFBDC3C7);
  static const Color darkGray = Color(0xFF7F8C8D);
}

/// Tipografía personalizada
class AppTypography {
  static const String fontFamily = 'Roboto';

  // Estilos de texto
  static const TextStyle headline1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
  );

  static const TextStyle headline2 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
  );

  static const TextStyle headline3 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.black,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.darkGray,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.mediumGray,
  );

  static const TextStyle labelLarge = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
  );

  static const TextStyle labelMedium = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
  );
}

/// Extensión de tema personalizada
class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  final Color cardBackground;
  final Color dividerColor;
  final Color inputBackground;
  final Color successBackground;
  final Color errorBackground;
  final Color warningBackground;

  const AppThemeExtension({
    required this.cardBackground,
    required this.dividerColor,
    required this.inputBackground,
    required this.successBackground,
    required this.errorBackground,
    required this.warningBackground,
  });

  @override
  ThemeExtension<AppThemeExtension> copyWith({
    Color? cardBackground,
    Color? dividerColor,
    Color? inputBackground,
    Color? successBackground,
    Color? errorBackground,
    Color? warningBackground,
  }) {
    return AppThemeExtension(
      cardBackground: cardBackground ?? this.cardBackground,
      dividerColor: dividerColor ?? this.dividerColor,
      inputBackground: inputBackground ?? this.inputBackground,
      successBackground: successBackground ?? this.successBackground,
      errorBackground: errorBackground ?? this.errorBackground,
      warningBackground: warningBackground ?? this.warningBackground,
    );
  }

  @override
  ThemeExtension<AppThemeExtension> lerp(
      ThemeExtension<AppThemeExtension>? other, double t) {
    if (other is! AppThemeExtension) {
      return this;
    }
    return AppThemeExtension(
      cardBackground: Color.lerp(cardBackground, other.cardBackground, t)!,
      dividerColor: Color.lerp(dividerColor, other.dividerColor, t)!,
      inputBackground: Color.lerp(inputBackground, other.inputBackground, t)!,
      successBackground:
          Color.lerp(successBackground, other.successBackground, t)!,
      errorBackground: Color.lerp(errorBackground, other.errorBackground, t)!,
      warningBackground:
          Color.lerp(warningBackground, other.warningBackground, t)!,
    );
  }
}

/// Tema de la aplicación
class AppTheme {
  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
      ),
      fontFamily: AppTypography.fontFamily,
      scaffoldBackgroundColor: AppColors.lightGray,
      extensions: <ThemeExtension<dynamic>>[
        AppThemeExtension(
          cardBackground: AppColors.white,
          dividerColor: AppColors.mediumGray,
          inputBackground: AppColors.lightGray,
          successBackground: AppColors.success.withOpacity(0.1),
          errorBackground: AppColors.error.withOpacity(0.1),
          warningBackground: AppColors.warning.withOpacity(0.1),
        ),
      ],
      // AppBar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTypography.headline3.copyWith(
          color: AppColors.white,
        ),
      ),
      // Elevated Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.secondary,
          foregroundColor: AppColors.white,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: AppTypography.labelLarge.copyWith(color: AppColors.white),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      // Text Button Theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.secondary,
          textStyle: AppTypography.labelLarge,
        ),
      ),
      // Outlined Button Theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.secondary,
          side: BorderSide(color: AppColors.secondary),
          textStyle: AppTypography.labelLarge,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.lightGray,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.mediumGray),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.mediumGray),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.secondary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.error, width: 2),
        ),
        labelStyle: AppTypography.labelLarge,
        hintStyle: AppTypography.bodyMedium,
        errorStyle: AppTypography.bodySmall.copyWith(color: AppColors.error),
      ),
      // Card Theme
      cardTheme: CardThemeData(
        color: AppColors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      // Divider Theme
      dividerTheme: DividerThemeData(
        color: AppColors.mediumGray,
        thickness: 1,
        space: 16,
      ),
      // List Tile Theme
      listTileTheme: ListTileThemeData(
        titleTextStyle: AppTypography.bodyLarge,
        subtitleTextStyle: AppTypography.bodyMedium,
      ),
    );
  }

  static ThemeData darkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.dark,
      ),
      fontFamily: AppTypography.fontFamily,
      scaffoldBackgroundColor: AppColors.primaryDark,
      extensions: <ThemeExtension<dynamic>>[
        AppThemeExtension(
          cardBackground: AppColors.primaryLight,
          dividerColor: AppColors.darkGray,
          inputBackground: AppColors.primary,
          successBackground: AppColors.success.withOpacity(0.2),
          errorBackground: AppColors.error.withOpacity(0.2),
          warningBackground: AppColors.warning.withOpacity(0.2),
        ),
      ],
    );
  }
}

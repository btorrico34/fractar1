import 'package:flutter/material.dart';

/// Configuración del tema visual de la aplicación FRACTAR
///
/// Define los colores, estilos de texto y temas de componentes
/// siguiendo un esquema de colores púrpura claro.
class AppTheme {
  /// Color primario: Púrpura claro
  static const Color primaryColor = Color(0xFFE1BEE7);

  /// Color primario oscuro: Púrpura oscuro
  static const Color primaryDark = Color(0xFF9C27B0);

  /// Color de fondo: Blanco
  static const Color backgroundColor = Color(0xFFFFFFFF);

  /// Color de texto principal: Negro/gris oscuro
  static const Color textColor = Color(0xFF212121);

  /// Color de texto secundario: Gris medio
  static const Color textSecondary = Color(0xFF757575);

  /// Color de acento: Púrpura muy claro
  static const Color accentColor = Color(0xFFF3E5F5);

  /// Retorna el tema claro de la aplicación
  ///
  /// Configura todos los componentes de Material Design 3
  /// con los colores y estilos personalizados de FRACTAR.
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
        secondary: primaryDark,
        background: backgroundColor,
        surface: accentColor,
      ),
      scaffoldBackgroundColor: backgroundColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: textColor),
        titleTextStyle: TextStyle(
          color: textColor,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: textColor,
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
        displayMedium: TextStyle(
          color: textColor,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        displaySmall: TextStyle(
          color: textColor,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: TextStyle(color: textColor, fontSize: 16),
        bodyMedium: TextStyle(color: textColor, fontSize: 14),
        bodySmall: TextStyle(color: textSecondary, fontSize: 12),
      ),
      cardTheme: CardThemeData(
        color: primaryColor,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: primaryDark,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: primaryColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primaryDark, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primaryDark, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primaryDark, width: 2),
        ),
      ),
    );
  }
}

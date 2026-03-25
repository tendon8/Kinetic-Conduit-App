import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand Colors
  static const Color background = Color(0xFF0e0e0e);
  static const Color primary = Color(0xFF8eff71);
  static const Color primaryContainer = Color(0xFF2ff801);
  static const Color secondary = Color(0xFF00d0ff); // Neon Blue
  static const Color secondaryDim = Color(0xFF007ba2);
  static const Color secondaryContainer = Color(0xFF00445d);
  
  // Surface Colors for Hierarchy
  static const Color surfaceLowest = Color(0xFF000000); // Only for deep void
  static const Color surfaceDim = Color(0xFF141414);
  static const Color surface = Color(0xFF1a1a1a);
  static const Color surfaceContainerLow = Color(0xFF202020);
  static const Color surfaceContainer = Color(0xFF2a2a2a);
  static const Color surfaceContainerHigh = Color(0xFF333333);
  static const Color surfaceContainerHighest = Color(0xFF404040);
  static const Color surfaceBright = Color(0xFF4f4f4f);
  static const Color surfaceVariant = Color(0x66404040); // 40% opacity for glass
  
  static const Color onSurface = Color(0xFFffffff);
  
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      primaryColor: primary,
      colorScheme: const ColorScheme.dark(
        background: background,
        surface: surface,
        primary: primary,
        secondary: secondary,
        onSurface: onSurface,
        onPrimary: Colors.black,
        onSecondary: Colors.black,
      ),
      textTheme: TextTheme(
        // Athletic Voice (Lexend) - Display & Headlines
        displayLarge: GoogleFonts.lexend(fontSize: 64, fontWeight: FontWeight.bold, color: onSurface, letterSpacing: -1.0),
        displayMedium: GoogleFonts.lexend(fontSize: 48, fontWeight: FontWeight.w700, color: onSurface, letterSpacing: -0.5),
        headlineLarge: GoogleFonts.lexend(fontSize: 32, fontWeight: FontWeight.w600, color: onSurface),
        headlineMedium: GoogleFonts.lexend(fontSize: 28, fontWeight: FontWeight.w600, color: onSurface),
        titleLarge: GoogleFonts.lexend(fontSize: 22, fontWeight: FontWeight.w600, color: onSurface),
        titleMedium: GoogleFonts.lexend(fontSize: 16, fontWeight: FontWeight.w600, color: onSurface),
        titleSmall: GoogleFonts.lexend(fontSize: 14, fontWeight: FontWeight.w600, color: onSurface),
        
        // Data Voice (Manrope) - Body & Labels
        bodyLarge: GoogleFonts.manrope(fontSize: 16, fontWeight: FontWeight.w400, color: onSurface),
        bodyMedium: GoogleFonts.manrope(fontSize: 14, fontWeight: FontWeight.w400, color: onSurface.withOpacity(0.8)),
        bodySmall: GoogleFonts.manrope(fontSize: 12, fontWeight: FontWeight.w400, color: onSurface.withOpacity(0.7)),
        labelLarge: GoogleFonts.manrope(fontSize: 14, fontWeight: FontWeight.w600, color: onSurface, letterSpacing: 0.5),
        labelMedium: GoogleFonts.manrope(fontSize: 12, fontWeight: FontWeight.w600, color: onSurface, letterSpacing: 0.5),
        labelSmall: GoogleFonts.manrope(fontSize: 10, fontWeight: FontWeight.w600, color: onSurface, letterSpacing: 0.5),
      ),
    );
  }
}

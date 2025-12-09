import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => const WastePickupApp(),
    ),
  );
}

class WastePickupApp extends StatelessWidget {
  const WastePickupApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoWaste',
      debugShowCheckedModeBanner: false,
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      theme: _buildTheme(),
      themeMode: ThemeMode.dark, // Enforce Dark Mode for the Vibe
      home: const HomeScreen(),
    );
  }

  ThemeData _buildTheme() {
    // Design System 2.0: Eco-Brutalist
    const primaryNeon = Color(0xFFCCFF00); // Electric Lime
    const deepBlack = Color(0xFF0F0F0F); // Void Black
    const surfaceGrey = Color(0xFF1F1F1F); // Surface

    final baseTheme = ThemeData.dark();

    return baseTheme.copyWith(
      scaffoldBackgroundColor: deepBlack,
      primaryColor: primaryNeon,
      colorScheme: const ColorScheme.dark(
        primary: primaryNeon,
        secondary: Colors.white,
        surface: surfaceGrey,
        background: deepBlack,
        error: Color(0xFFFF4400),
      ),
      textTheme: GoogleFonts.manropeTextTheme(baseTheme.textTheme).copyWith(
        displayLarge: GoogleFonts.syne(
          color: Colors.white,
          fontWeight: FontWeight.w800,
          fontSize: 32,
        ),
        displayMedium: GoogleFonts.syne(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          fontSize: 24,
        ),
        headlineSmall: GoogleFonts.syne(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 20,
        ),
        bodyLarge: GoogleFonts.manrope(color: Colors.white, fontSize: 16),
        bodyMedium: GoogleFonts.manrope(color: Colors.white70, fontSize: 14),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.syne(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
    );
  }
}

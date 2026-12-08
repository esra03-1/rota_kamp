import 'package:flutter/material.dart';

/// Rota Kamp uygulamasının doğa temalı renk paleti ve Material 3 tema ayarları.
class UygulamaTemasi {
  UygulamaTemasi._();

  static const Color anaRenk = Color(0xFF244B3C);
  static const Color vurguRenk = Color(0xFFC76A3B);
  static const Color zeminRenk = Color(0xFFF6F5F0);
  static const Color kartZemin = Color(0xFFFFFFFF);
  static const Color anaYazi = Color(0xFF202B25);
  static const Color ikincilYazi = Color(0xFF616C64);
  static const Color sinirRenk = Color(0xFFE2E5DF);
  static const Color yumusakYesil = Color(0xFFEAF0EC);

  static ThemeData olustur() {
    final ColorScheme renkSemasi = ColorScheme.fromSeed(
      seedColor: anaRenk,
      primary: anaRenk,
      onPrimary: Colors.white,
      secondary: vurguRenk,
      onSecondary: Colors.white,
      surface: kartZemin,
      onSurface: anaYazi,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: renkSemasi,
      scaffoldBackgroundColor: zeminRenk,
      appBarTheme: const AppBarTheme(
        backgroundColor: zeminRenk,
        foregroundColor: anaYazi,
        elevation: 0,
        scrolledUnderElevation: 1,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: anaYazi,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
      ),
      cardTheme: CardThemeData(
        color: kartZemin,
        elevation: 1,
        shadowColor: const Color(0x14202B25),
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: sinirRenk),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: anaRenk,
          foregroundColor: Colors.white,
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: anaRenk,
          side: const BorderSide(color: anaRenk),
          minimumSize: const Size(0, 44),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: anaRenk,
          textStyle: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: kartZemin,
        hintStyle: const TextStyle(color: ikincilYazi),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: sinirRenk),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: sinirRenk),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: anaRenk, width: 1.5),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: kartZemin,
        selectedColor: anaRenk,
        labelStyle: const TextStyle(
          color: anaYazi,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        secondaryLabelStyle: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
        side: const BorderSide(color: sinirRenk),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        showCheckmark: false,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: anaYazi,
        contentTextStyle: const TextStyle(color: Colors.white),
        actionTextColor: const Color(0xFFF3B38E),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: sinirRenk,
        thickness: 1,
      ),
    );
  }
}

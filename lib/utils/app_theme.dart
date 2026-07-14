import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  const AppTheme();

  static final ThemeData theme = ThemeData(
    useMaterial3: true,
    textTheme: GoogleFonts.hankenGroteskTextTheme(),
    colorScheme: .fromSeed(seedColor: Colors.blueGrey),
    appBarTheme: const AppBarThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      shadowColor: Color(0xffC6C6CD),
      elevation: 2,
    ),
    scaffoldBackgroundColor: const Color(0xffF7F9FB),
    inputDecorationTheme: InputDecorationThemeData(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(0),
        borderSide: const BorderSide(
          color: Color(0xffE2E8F0),
        ),
      ),
      hintStyle: const TextStyle(
        color: Color(0xffC6C6CD),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(0),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(0),
        ),
      ),
    ),
  );
}

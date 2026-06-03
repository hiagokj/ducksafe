import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

class AppTheme {

  static ThemeData get lightTheme {

    return ThemeData(

      useMaterial3: true,

      brightness: Brightness.light,

      scaffoldBackgroundColor:
          const Color(0xFFEAEAEA),

      textTheme:
          GoogleFonts.poppinsTextTheme(),

      colorScheme: ColorScheme.light(

        primary: Colors.black,

        secondary: Colors.grey.shade800,
      ),

      appBarTheme: AppBarTheme(

        backgroundColor:
            Colors.transparent,

        elevation: 0,

        centerTitle: true,

        foregroundColor:
            Colors.black,

        titleTextStyle:
            GoogleFonts.poppins(

          color: Colors.black,

          fontSize: 22,

          fontWeight:
              FontWeight.bold,
        ),
      ),

      elevatedButtonTheme:
          ElevatedButtonThemeData(

        style:
            ElevatedButton.styleFrom(

          backgroundColor:
              Colors.black,

          foregroundColor:
              Colors.white,

          minimumSize:
              const Size(
            double.infinity,
            55,
          ),

          shape:
              RoundedRectangleBorder(

            borderRadius:
                BorderRadius.circular(
              16,
            ),
          ),
        ),
      ),

      inputDecorationTheme:
          InputDecorationTheme(

        filled: true,

        fillColor: Colors.black,

        labelStyle:
            const TextStyle(
          color: Colors.white70,
        ),

        hintStyle:
            const TextStyle(
          color: Colors.white38,
        ),

        prefixIconColor:
            Colors.white70,

        suffixIconColor:
            Colors.white70,

        border:
            OutlineInputBorder(

          borderRadius:
              BorderRadius.circular(
            16,
          ),

          borderSide:
              BorderSide.none,
        ),
      ),

      floatingActionButtonTheme:
          const FloatingActionButtonThemeData(

        backgroundColor:
            Colors.black,

        foregroundColor:
            Colors.white,
      ),

      cardColor: Colors.white,
    );
  }

  static ThemeData get darkTheme {

    return ThemeData(

      useMaterial3: true,

      brightness: Brightness.dark,

      scaffoldBackgroundColor:
          const Color(0xFF121212),

      textTheme:
          GoogleFonts.poppinsTextTheme(
        ThemeData.dark().textTheme,
      ),

      colorScheme: const ColorScheme.dark(

        primary: Colors.white,

        secondary: Colors.white70,
      ),

      appBarTheme: AppBarTheme(

        backgroundColor:
            Colors.transparent,

        elevation: 0,

        centerTitle: true,

        foregroundColor:
            Colors.white,

        titleTextStyle:
            GoogleFonts.poppins(

          color: Colors.white,

          fontSize: 22,

          fontWeight:
              FontWeight.bold,
        ),
      ),

      elevatedButtonTheme:
          ElevatedButtonThemeData(

        style:
            ElevatedButton.styleFrom(

          backgroundColor:
              Colors.white,

          foregroundColor:
              Colors.black,

          minimumSize:
              const Size(
            double.infinity,
            55,
          ),

          shape:
              RoundedRectangleBorder(

            borderRadius:
                BorderRadius.circular(
              16,
            ),
          ),
        ),
      ),

      inputDecorationTheme:
          InputDecorationTheme(

        filled: true,

        fillColor:
            const Color(0xFF1E1E1E),

        labelStyle:
            const TextStyle(
          color: Colors.white70,
        ),

        hintStyle:
            const TextStyle(
          color: Colors.white38,
        ),

        prefixIconColor:
            Colors.white70,

        suffixIconColor:
            Colors.white70,

        border:
            OutlineInputBorder(

          borderRadius:
              BorderRadius.circular(
            16,
          ),

          borderSide:
              BorderSide.none,
        ),
      ),

      floatingActionButtonTheme:
          const FloatingActionButtonThemeData(

        backgroundColor:
            Colors.white,

        foregroundColor:
            Colors.black,
      ),

      cardColor:
          const Color(0xFF1E1E1E),
    );
  }
}
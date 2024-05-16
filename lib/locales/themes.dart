import 'package:flutter/material.dart';

class Themes {
  static ThemeData lightMode = ThemeData.light().copyWith(
    colorScheme: ColorScheme.light(
      brightness: Brightness.light,
      primary: Colors.white,
      onPrimary: Colors.grey[800] as Color,
      secondary: const Color.fromARGB(255, 58, 183, 110),
      onSecondary: Colors.grey[600] as Color,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: IconThemeData(
        color: Colors.grey[600] as Color,
      ),
      titleTextStyle: const TextStyle(
          fontSize: 20, fontWeight: FontWeight.bold, color: Colors.grey),
    ),
    listTileTheme: const ListTileThemeData(
      tileColor: Colors.transparent,
      textColor: Colors.grey,
      iconColor: Color.fromARGB(255, 168, 168, 168),
    ),
    
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(
          color: Colors.grey[600] as Color,
          width: 2.0,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Color.fromARGB(255, 58, 183, 110),
          width: 2.0,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey[600] as Color, width: 1.5),
        borderRadius: BorderRadius.circular(10),
      ),
      labelStyle: TextStyle(
        fontSize: 16.0,
        color: Colors.grey[600] as Color,
      ),
      floatingLabelStyle: TextStyle(
        fontSize: 16.0,
        color: Colors.grey[600] as Color,
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Colors.red,
          width: 2.0,
        ),
      ),
      errorStyle: const TextStyle(color: Colors.red),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Colors.red,
          width: 1.0,
        ),
      ),
      prefixIconColor: Colors.grey[600] as Color,
      suffixIconColor: Colors.grey[600] as Color,
      filled: false,
      contentPadding: const EdgeInsets.all(10),
    ),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: Color.fromARGB(255, 58, 183, 110),
      selectionColor: Color.fromARGB(109, 104, 58, 183),
      selectionHandleColor: Color.fromARGB(255, 58, 183, 110),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: Colors.grey[800] as Color, // button text color
      ),
    ),
  );

  //----Dark Mode
  static ThemeData darkMode = ThemeData.dark().copyWith(
    colorScheme: ColorScheme.dark(
      brightness: Brightness.dark,
      primary: Colors.grey[900] as Color,
      onPrimary: Colors.white70,
      secondary: const Color.fromARGB(255, 58, 183, 110),
      onSecondary: Colors.grey[400] as Color,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: IconThemeData(
        color: Colors.grey,
      ),
      titleTextStyle: TextStyle(
          fontSize: 20, fontWeight: FontWeight.bold, color: Colors.grey),
    ),
    listTileTheme: const ListTileThemeData(
      tileColor: Colors.transparent,
      textColor: Colors.grey,
      iconColor: Color.fromARGB(255, 168, 168, 168),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Colors.grey,
          width: 1.0,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Color.fromARGB(255, 58, 183, 110),
          width: 2.0,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
      labelStyle: const TextStyle(
        fontSize: 16.0,
        color: Colors.grey,
      ),
      floatingLabelStyle: const TextStyle(
        fontSize: 16.0,
        color: Colors.grey,
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Colors.red,
          width: 1.0,
        ),
      ),
      errorStyle: const TextStyle(color: Colors.red),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Colors.red,
          width: 1.0,
        ),
      ),
      prefixIconColor: Colors.grey,
      suffixIconColor: Colors.grey,
      filled: false,
      contentPadding: const EdgeInsets.all(10),
    ),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: Color.fromARGB(255, 58, 183, 110),
      selectionColor: Color.fromARGB(109, 104, 58, 183),
      selectionHandleColor: Color.fromARGB(255, 58, 183, 110),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: Colors.white, // button text color
      ),
    ),
  );
}

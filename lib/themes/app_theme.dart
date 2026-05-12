import 'package:flutter/material.dart';

// بنعمل theme بتاعي
// بعمل provider

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    primaryColor: Colors.amber,
    scaffoldBackgroundColor: Colors.blueGrey,
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: Colors.green),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: Colors.black,
    primaryColor: Colors.blue,
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: Colors.pink),
    ),
  );
}

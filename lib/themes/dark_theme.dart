import 'package:flutter/material.dart';
import 'base_text_theme.dart';

final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  primarySwatch: Colors.deepPurple,
  scaffoldBackgroundColor: Colors.black,
  fontFamily: 'Fredoka',
  textTheme: baseTextTheme.apply(bodyColor: Colors.white, displayColor: Colors.white),
  primaryTextTheme: baseTextTheme.apply(bodyColor: Colors.white, displayColor: Colors.white),
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.deepPurple.shade700,
    titleTextStyle: baseTextTheme.titleLarge?.copyWith(color: Colors.white) ??
        TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600),
    toolbarTextStyle: baseTextTheme.labelLarge?.copyWith(color: Colors.white) ??
        TextStyle(fontSize: 14, color: Colors.white),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.deepPurple.shade700,
      textStyle: baseTextTheme.labelLarge?.copyWith(color: Colors.white),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      textStyle: baseTextTheme.labelLarge?.copyWith(color: Colors.white),
      foregroundColor: Colors.deepPurpleAccent.shade100,
    ),
  ),
  iconTheme: const IconThemeData(color: Colors.white),
);

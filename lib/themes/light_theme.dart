import 'package:flutter/material.dart';
import 'base_text_theme.dart';

final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  primarySwatch: Colors.deepPurple,
  scaffoldBackgroundColor: Colors.white,
  fontFamily: 'Fredoka',
  textTheme: baseTextTheme,
  primaryTextTheme: baseTextTheme,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.deepPurple,
    titleTextStyle: baseTextTheme.titleLarge?.copyWith(color: Colors.white) ??
        TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600),
    toolbarTextStyle: baseTextTheme.labelLarge ?? TextStyle(fontSize: 14),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.deepPurple,
      textStyle: baseTextTheme.labelLarge,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      textStyle: baseTextTheme.labelLarge,
      foregroundColor: Colors.deepPurple,
    ),
  ),
  iconTheme: const IconThemeData(color: Colors.deepPurple),
);

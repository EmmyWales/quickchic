import 'package:flutter/material.dart';

class AppFonts {
  static const String primaryFont = 'Poppins';
  static const String secondaryFont = 'Montserrat';

  static TextStyle heading1 = const TextStyle(
    fontFamily: primaryFont,
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );

  static TextStyle body = const TextStyle(
    fontFamily: secondaryFont,
    fontSize: 16,
    fontWeight: FontWeight.normal,
  );

  static TextStyle caption = const TextStyle(
    fontFamily: secondaryFont,
    fontSize: 12,
    color: Colors.grey,
  );
}

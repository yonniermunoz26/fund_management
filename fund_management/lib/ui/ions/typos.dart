import 'package:flutter/material.dart';

class TypoHeading {
  static TextStyle get h1 => const TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    height: 24 / 28,
  );
  static TextStyle get h2 => const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    height: 20 / 24,
  );
  static TextStyle get h3 => const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    height: 18 / 22,
  );
}

class TypoBody {
  static TextStyle get body1 => const TextStyle(fontSize: 16, height: 16 / 20);
  static TextStyle get body2 => const TextStyle(fontSize: 14, height: 14 / 18);
}

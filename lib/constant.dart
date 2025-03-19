import 'package:flutter/material.dart';

class AppFonts {
  // Main font constant using the manually added font
  static const String _fontFamily = 'AlternateGotNo3D';

  static final TextStyle alternateGotNo3D = const TextStyle(
    fontFamily: _fontFamily, // Use the local font family
    fontWeight: FontWeight.w400,
    letterSpacing: 0.5,
  );

  // Common text variants with AlternateGotNo3D
  static final TextStyle heading1 = alternateGotNo3D.copyWith(
    fontSize: 32.0,
    fontWeight: FontWeight.bold,
  );

  static final TextStyle heading2 = alternateGotNo3D.copyWith(
    fontSize: 24.0,
    fontWeight: FontWeight.bold,
  );

  static final TextStyle bodyText = alternateGotNo3D.copyWith(
    fontSize: 16.0,
  );

  static final TextStyle caption = alternateGotNo3D.copyWith(
    fontSize: 14.0,
    color: Colors.grey[600],
  );

  static final TextStyle button = alternateGotNo3D.copyWith(
    fontSize: 16.0,
    fontWeight: FontWeight.w500,
  );
}

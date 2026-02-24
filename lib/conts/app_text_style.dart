import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyle {
  static final titleBlack16 = GoogleFonts.playfairDisplay(
    fontSize: 16,
    color: Color(0xFF000000),
    fontWeight: FontWeight.normal,
  );
  static final tasbihText1 = GoogleFonts.playfairDisplay(
    fontSize: 20,
    color: Color(0xFFFFFFFF),
    fontWeight: FontWeight.bold,
  );
  static final tasbihText2 = GoogleFonts.dmSans(
    fontSize: 14,
    color: Color(0xFF764CA5),
    fontWeight: FontWeight.bold,
  );
  static final tasbihText3 = GoogleFonts.playfairDisplay(
    fontSize: 20,
    color: Color(0xFFFFFFFF),
    fontWeight: FontWeight.bold,
  );
  static final tasbihText4 = GoogleFonts.dmSans(
    fontSize: 20,
    color: Color(0xFFFFFFFF),
    fontWeight: FontWeight.bold,
  );
  static final tasbihText5 = GoogleFonts.dmSans(
    fontSize: 14,
    color: Color(0xFF764CA5),
    fontWeight: FontWeight.bold,
  );
  static final addTheme = GoogleFonts.playfairDisplay(
    fontSize: 16,
    color: Color(0xFF000000),
    fontWeight: FontWeight.bold,
  );
  static final bottomNav = GoogleFonts.playfairDisplay(
    fontSize: 10,
    color: Color(0xFFFFFFFF),
    fontWeight: FontWeight.bold,
  );
}

class ElevatedButtonStyle {
  static final ElevatedButton1 = ElevatedButton.styleFrom(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
    minimumSize: Size(35, 44),
  );
}

class BoxDecorationStyle {
  static final BoxDecoration1 = BoxDecoration(
    borderRadius: BorderRadius.circular(5),
  );
}

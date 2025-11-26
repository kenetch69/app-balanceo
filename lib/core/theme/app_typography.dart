import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class AppTypography {
  static const body1 = TextStyle(fontSize: 16, fontWeight: FontWeight.normal);

  static const h1 = TextStyle(fontSize: 49, fontWeight: FontWeight.w300);

  static final title = GoogleFonts.lato(fontSize: 24);
  static final title1 = GoogleFonts.lato(
    fontSize: 25,
    fontWeight: FontWeight.bold,
  );
  static final title2 = GoogleFonts.lato(fontSize: 12);
  static final title3 = GoogleFonts.raleway(
    fontSize: 12,
    fontWeight: FontWeight.bold,
  );
  static final title4 = GoogleFonts.raleway(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );

  static final cardTitle = GoogleFonts.montserrat(
    fontSize: 24,
    fontWeight: FontWeight.w400,
    height: 1.0,
    letterSpacing: 0.0,
  );

  static final cardSubtitle = GoogleFonts.montserrat(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.357,
    letterSpacing: 0.28,
  );

  static final textFieldInput = GoogleFonts.montserrat(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.5,
    letterSpacing: 0.0,
  );

  static final textFieldDisabledInput = GoogleFonts.montserrat(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.5,
    letterSpacing: 0.0,
  );

  static final linkQuestion = GoogleFonts.montserrat(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.0,
  );

  static final pinCodeInput = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.714,
    letterSpacing: 0.0,
  );

  static final verificationCodeLabel = GoogleFonts.montserrat(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.0,
    letterSpacing: 0.0,
  );

  static final linkTextLabel = GoogleFonts.montserrat(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.0,
    letterSpacing: 0.0,
  );

  static final menuoption = GoogleFonts.montserrat(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.0,
  );

  static final appBarTitle = GoogleFonts.montserrat(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  static final appBarSubtitle = GoogleFonts.montserrat(
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );

  static final buttonLabel = GoogleFonts.montserrat(
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );
}
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  static TextStyle title36() => GoogleFonts.buenard(
        fontSize: 36,
        fontWeight: FontWeight.w400,
        color: AppColors.darkGreen,
      );

  static TextStyle item40() => GoogleFonts.buenard(
        fontSize: 40,
        fontWeight: FontWeight.w400,
        color: AppColors.darkGreen,
      );

  static TextStyle item32() => GoogleFonts.buenard(
        fontSize: 32,
        fontWeight: FontWeight.w400,
        color: AppColors.darkGreen,
      );

  static TextStyle paperTitle() => GoogleFonts.buenard(
        fontSize: 40,
        fontWeight: FontWeight.w400,
        color: AppColors.darkGreen,
      );

  static TextStyle mockTitle() => GoogleFonts.buenard(
        fontSize: 36,
        fontWeight: FontWeight.w400,
        color: AppColors.darkGreen,
      );

  static TextStyle mockQuestion() => GoogleFonts.buenard(
        fontSize: 20,
        fontWeight: FontWeight.w400,
        color: Colors.black,
      );

  static TextStyle congratsHeading() => GoogleFonts.buenard(
        fontSize: 36,
        fontWeight: FontWeight.w400,
        color: AppColors.darkGreen,
      );

  static TextStyle score() => GoogleFonts.buenard(
        fontSize: 64,
        fontWeight: FontWeight.w400,
        color: AppColors.darkGreen,
      );

  static TextStyle buttonLabel() => GoogleFonts.buenard(
        fontSize: 24,
        fontWeight: FontWeight.w400,
        color: Colors.white,
      );

  static TextStyle pastPapersButton() => GoogleFonts.buenard(
        fontSize: 36,
        fontWeight: FontWeight.w400,
        color: Colors.white,
      );

  static TextStyle chatInputHint() => const TextStyle(
        fontFamily: 'Inter',
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: Color(0xFFB3B3B3),
      );

  static TextStyle chatAreaHint() => const TextStyle(
        fontFamily: 'Inter',
        fontSize: 32,
        fontWeight: FontWeight.w400,
        color: Colors.black,
      );
}

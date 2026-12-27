import 'package:evently_app/core/utils/size_config.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppStyles {
  static bool _isArabic(BuildContext context) {
    try {
      return Localizations.localeOf(context).languageCode == 'ar';
    } catch (_) {
      return false;
    }
  }

  static TextStyle jockeyOne36(BuildContext context) {
    return GoogleFonts.jockeyOne(
      fontSize: 36.sp(context),
      fontWeight: FontWeight.normal,
      color: Theme.of(context).colorScheme.primary,
    );
  }

  static TextStyle inter24(BuildContext context) {
    if (_isArabic(context)) {
      return GoogleFonts.cairo(
        fontSize: 24.sp(context),
        fontWeight: FontWeight.normal,
      );
    }
    return GoogleFonts.inter(
      fontSize: 24.sp(context),
      fontWeight: FontWeight.normal,
    );
  }

  static TextStyle inter20(BuildContext context) {
    if (_isArabic(context)) {
      return GoogleFonts.cairo(
        fontSize: 20.sp(context),
        fontWeight: FontWeight.normal,
      );
    }
    return GoogleFonts.inter(
      fontSize: 20.sp(context),
      fontWeight: FontWeight.normal,
    );
  }

  static TextStyle inter16(BuildContext context) {
    if (_isArabic(context)) {
      return GoogleFonts.cairo(
        fontSize: 16.sp(context),
        fontWeight: FontWeight.normal,
      );
    }
    return GoogleFonts.inter(
      fontSize: 16.sp(context),
      fontWeight: FontWeight.normal,
    );
  }

  static TextStyle inter14(BuildContext context) {
    if (_isArabic(context)) {
      return GoogleFonts.cairo(
        fontSize: 14.sp(context),
        fontWeight: FontWeight.normal,
      );
    }
    return GoogleFonts.inter(
      fontSize: 14.sp(context),
      fontWeight: FontWeight.normal,
    );
  }
}

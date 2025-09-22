import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'constants.dart';

ThemeData lightThemeData(BuildContext context) {
  return ThemeData.light().copyWith(
    textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme)
        .apply(bodyColor: kContentColorLightTheme)
        .copyWith(
          displayLarge: GoogleFonts.ptSans(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: kContentColorLightTheme,
          ),
          displayMedium: GoogleFonts.roboto(
            fontSize: 20.sp,
            fontWeight: FontWeight.normal,
            color: kContentColorLightTheme,
          ),
          displaySmall: GoogleFonts.poppins(
            fontSize: 22.sp,
            fontWeight: FontWeight.normal,
            color: kContentColorLightTheme,
          ),
          headlineMedium: GoogleFonts.montserrat(
            fontSize: 22.sp,
            fontWeight: FontWeight.w700,
            color: kContentColorLightTheme,
          ),
          headlineSmall: GoogleFonts.concertOne(
            fontSize: 22.sp,
            fontWeight: FontWeight.normal,
            color: kContentColorLightTheme,
          ),
          titleLarge: GoogleFonts.barlowCondensed(
            fontSize: 22.sp,
            fontWeight: FontWeight.normal,
            color: kContentColorLightTheme,
          ),
        ),
  );
}

ThemeData darkThemeData(BuildContext context) {
  return ThemeData.dark().copyWith(
    textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme)
        .apply(bodyColor: kContentColorDarkTheme)
        .copyWith(
          displayLarge: GoogleFonts.ptSans(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: kContentColorDarkTheme,
          ),
          displayMedium: GoogleFonts.roboto(
            fontSize: 20.sp,
            fontWeight: FontWeight.normal,
            color: kContentColorDarkTheme,
          ),
          displaySmall: GoogleFonts.poppins(
            fontSize: 22.sp,
            fontWeight: FontWeight.normal,
            color: kContentColorDarkTheme,
          ),
          headlineMedium: GoogleFonts.montserrat(
            fontSize: 22.sp,
            fontWeight: FontWeight.w700,
            color: kContentColorDarkTheme,
          ),
          headlineSmall: GoogleFonts.concertOne(
            fontSize: 22.sp,
            fontWeight: FontWeight.normal,
            color: kContentColorDarkTheme,
          ),
          titleLarge: GoogleFonts.barlowCondensed(
            fontSize: 22.sp,
            fontWeight: FontWeight.normal,
            color: kContentColorDarkTheme,
          ),
        ),
  );
}

const appBarTheme = AppBarTheme(centerTitle: false, elevation: 0);

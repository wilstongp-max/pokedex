import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const colorSed = Color(0xFF000029);
const scaffoldBackgroundColor = Colors.white;

//todo slos estilos manejamos aquí
class AppTheme {
  ThemeData getTheme() => ThemeData(
      //ajustes generales
      useMaterial3: true,
      colorSchemeSeed: colorSed,
      scaffoldBackgroundColor: scaffoldBackgroundColor,
      //
      //bottomNavigationBarTheme: BottomNavigationBarThemeData(),
      textTheme: TextTheme(
          titleLarge: GoogleFonts.nunito().copyWith(
              //textos
              fontSize: 40,
              fontWeight: FontWeight.bold),
          titleMedium: GoogleFonts.nunito().copyWith(
              //textos
              fontSize: 30,
              fontWeight: FontWeight.bold),
          titleSmall: GoogleFonts.nunito().copyWith(
            //textos
            fontSize: 20,
          ),
          bodyMedium: GoogleFonts.nunito().copyWith(
            //textos
            fontSize: 14,
          )));
}

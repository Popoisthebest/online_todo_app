import 'package:flutter/material.dart';

final ThemeData appTheme = ThemeData(
  scaffoldBackgroundColor: Colors.white,
  textTheme: TextTheme(
      displayLarge: TextStyle(
        color: Colors.black,
        fontSize: 48,
        fontFamily: 'Ghanachocolate',
        fontWeight: FontWeight.w400,
        letterSpacing: -1.20,
      ),
      titleMedium: TextStyle(
        color: Colors.black,
        fontSize: 20,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w700,
        letterSpacing: -0.50,
      ),
      bodyMedium: TextStyle(
        color: Colors.black,
        fontSize: 16,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w700,
        letterSpacing: -0.40,
      ),
      labelSmall: TextStyle(
        color: Colors.black.withOpacity(0.5),
        fontSize: 12,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w500,
        letterSpacing: -0.30,
      )),
);

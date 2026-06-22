import 'package:flutter/material.dart';
import 'package:islamy/core/themes/colors/app_color.dart';

class Apptheme {
  static ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: AppColor.BackgroundColor,
    primaryColor: AppColor.coffeColor,
    primaryColorDark: AppColor.BackgroundColor,
    primaryColorLight: AppColor.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      titleTextStyle: TextStyle(color: AppColor.coffeColor, fontSize: 24 ),
      centerTitle: true,
      iconTheme: IconThemeData(color: AppColor.coffeColor),
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: AppColor.white, fontSize: 20),
      bodyLarge: TextStyle(color: AppColor.white, fontSize: 24),
      bodySmall: TextStyle(color: AppColor.white, fontSize: 16),
    ),

    // primaryColor: AppColor.coffeColor,
    // fontFamily: "ElMessiri",
  );
}

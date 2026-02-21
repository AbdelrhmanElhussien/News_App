import 'package:flutter/material.dart';
import 'package:newsapp/app_Utils/app_colors.dart';
import 'package:newsapp/app_Utils/app_style.dart';

class appTheme {
  static final ThemeData lighteTheme = ThemeData(
    appBarTheme: AppBarThemeData(
      backgroundColor: app_colors.mainColorinDark,
      iconTheme: IconThemeData(color: app_colors.mainColorinLighte),
    ),
    drawerTheme: DrawerThemeData(
        backgroundColor: app_colors.mainTextinDark
    ),

      scaffoldBackgroundColor: app_colors.mainTextinLighte,
      textTheme: TextTheme(
          titleLarge: app_style.mediuem24Black,
          titleMedium: app_style.bold20White,
          titleSmall: app_style.mediuem20Black,
          labelMedium: app_style.bold20Black,
          labelSmall: app_style.mediuem14White,
          labelLarge: app_style.bold16White,
          headlineMedium: app_style.large24Black,
          headlineLarge: app_style.larg24white
      ),
      dividerColor: app_colors.mainTextinDark,
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor:app_colors.mainColorinLighte
      )

  );
  static final ThemeData DarkTheme = ThemeData(
    appBarTheme: AppBarThemeData(
      backgroundColor: app_colors.mainColorinLighte,
      iconTheme: IconThemeData(color: app_colors.mainColorinDark),
    ),

    drawerTheme: DrawerThemeData(
        backgroundColor: app_colors.mainColorinLighte
    ),

      scaffoldBackgroundColor: app_colors.mainColorinLighte,
      textTheme: TextTheme(
          titleMedium: app_style.bold20White,
          titleLarge: app_style.mediuem24White,
          titleSmall: app_style.mediuem20White,
          labelMedium: app_style.bold20Black,
          labelSmall: app_style.mediuem14Black,
          labelLarge: app_style.bold16Black,
          headlineMedium:app_style.larg24white ,
          headlineLarge: app_style.large24Black
      ),
      dividerColor: app_colors.mainTextinLighte,
      bottomSheetTheme: BottomSheetThemeData(
          backgroundColor: app_colors.mainColorinLighte
      )

  );
}

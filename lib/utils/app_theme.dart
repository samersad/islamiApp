import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_colors.dart';

class AppTheme{
  static final ThemeData darkTheme=ThemeData(
    scaffoldBackgroundColor: AppColors.transparentColor,
    //canvasColor: AppColors.primaryColor,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: AppColors.whiteColor,
      unselectedItemColor: AppColors.blackColor,
      //showSelectedLabels: true,
      //showUnselectedLabels: true,

    ),
    textTheme: TextTheme(),
      appBarTheme: AppBarTheme(
      color: AppColors.balckBgColor,
          centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.primaryColor),

  )
  );
}
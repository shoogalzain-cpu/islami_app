import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_colors.dart';

class AppThem {
  static final ThemeData darkThem = ThemeData(
    scaffoldBackgroundColor: AppColors.transparentColor,
    //backgroundColor: AppColors.primaryColor,
    //type: BottomNavigationBarType.fixed,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: AppColors.whiteColor,
      unselectedItemColor: AppColors.blackColor,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.blackBgColor,
      centerTitle: true,
      iconTheme: IconThemeData(color: AppColors.primaryColor),
    ),
  );
}

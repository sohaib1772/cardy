 import 'package:cardy/core/themes/app_colors.dart';
import 'package:cardy/core/themes/app_dark_colors.dart';
import 'package:cardy/core/themes/app_light_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class AppTheme {
 
  static final ThemeData theme = ThemeData(
    useMaterial3: false,
  brightness: Brightness.dark,
  scaffoldBackgroundColor:color(AppColors.backgroundColor),
  primaryColor: color(AppColors.buttonsBackground),
  cardColor: color(AppColors.buttonsBackground),
  canvasColor: color(AppColors.backgroundColor),
  dividerColor: color(AppColors.titlesAndTextColorSecondary),
  hintColor: color(AppColors.titlesAndTextColorSecondary),
  fontFamily: "Cairo",
  textTheme:  TextTheme(
    
    displayLarge: TextStyle(color: color(AppColors.titlesAndTextColor)),
    displayMedium: TextStyle(color: color(AppColors.titlesAndTextColor)),
    displaySmall: TextStyle(color: color(AppColors.titlesAndTextColor)),
    headlineMedium: TextStyle(color: color(AppColors.titlesAndTextColor)),
    headlineSmall: TextStyle(color: color(AppColors.titlesAndTextColor)),
    titleLarge: TextStyle(color: color(AppColors.titlesAndTextColor),fontSize: 26.sp,fontWeight: FontWeight.bold),
    bodyLarge: TextStyle(color: color(AppColors.titlesAndTextColorSecondary)),
    bodyMedium: TextStyle(color: color(AppColors.titlesAndTextColorSecondary)),
    bodySmall: TextStyle(color: color(AppColors.titlesAndTextColorSecondary)),
    
  ),
  appBarTheme:  AppBarTheme(
    backgroundColor: color(AppColors.backgroundColor),
    elevation: 0,

    iconTheme: IconThemeData(color: color(AppColors.titlesAndTextColor)),
    titleTextStyle: TextStyle(
      color: color(AppColors.titlesAndTextColor),
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: color(AppColors.backgroundColor),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),
  ),
  checkboxTheme: CheckboxThemeData(
    fillColor: WidgetStatePropertyAll(color(AppColors.checkBox)),
    checkColor: WidgetStatePropertyAll(color(AppColors.backgroundColor)),
  ),
  colorScheme: ColorScheme.dark(
    primary: color(AppColors.backgroundColor),
    secondary: color(AppColors.buttonsBackgroundSecondary),
    error: color(AppColors.red),
    surface: color(AppColors.cards),
    onPrimary: Colors.white,
    onSecondary: color(AppColors.titlesAndTextColor),
    onSurface: color(AppColors.titlesAndTextColor),
    onError: Colors.white,
    // ignore: deprecated_member_use
    background: color(AppColors.backgroundColor),
    // ignore: deprecated_member_use
    onBackground: color(AppColors.titlesAndTextColor),
  ),
  dropdownMenuTheme: DropdownMenuThemeData(
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(color: color(AppColors.titlesAndTextColorSecondary)),
      labelStyle: TextStyle(color: color(AppColors.titlesAndTextColor)),

      filled: true,
      fillColor: color(AppColors.cards),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide.none,
      ),
    ),
  ),

);
  

 static ThemeMode themeMode = Get.isDarkMode? ThemeMode.dark: ThemeMode.light;

  static Color color(AppColors color){
    if(Get.isDarkMode){
      return Color(AppDarkColors.getColor(color));
    }else{
      return Color(AppLightColors.getColor(color));
    }
  }
}

import 'package:cardy/core/themes/app_colors.dart';


class AppDarkColors {
   static const int backgroundColor = 0xFF090C1F;
  static const int titlesAndTextColor = 0xFFE6E6E8;
  static const int titlesAndTextColorSecondary = 0xFF84858F;
  static const int cards = 0xFF0F1221;
  static const int buttonsBackground = 0xFF465ABD;
  static const int buttonsBackgroundSecondary = 0xFF181F46;
  static const int checkBox = 0xFF009FA7;
  static const int red = 0xFFA64848;
  static const int green = 0xFF02525B;

  static int getColor(AppColors color) {
    switch (color) {
      case AppColors.backgroundColor:
        return backgroundColor;
      case AppColors.titlesAndTextColor:
        return titlesAndTextColor;
      case AppColors.titlesAndTextColorSecondary:
        return titlesAndTextColorSecondary;
      case AppColors.cards:
        return cards;
      case AppColors.buttonsBackground:
        return buttonsBackground;
      case AppColors.buttonsBackgroundSecondary:
        return buttonsBackgroundSecondary;
      case AppColors.checkBox:
        return checkBox;
      case AppColors.red:
        return red;
      case AppColors.green:
        return green;
    }
  
  }

}
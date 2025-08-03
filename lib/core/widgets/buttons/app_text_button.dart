import 'package:cardy/core/locale/locale_keys.dart';
import 'package:cardy/core/themes/app_colors.dart';
import 'package:cardy/core/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AppTextButton extends StatelessWidget {
   AppTextButton({super.key,this.primaryColor = true,required this.text,this.onPressed,this.fontSize = 14});
  bool primaryColor;
  String text;
  Function? onPressed;
  double fontSize;
  @override
  Widget build(BuildContext context) {
    return TextButton(

                            style: ButtonStyle(
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              visualDensity: VisualDensity(

                                horizontal: VisualDensity.minimumDensity,
                                vertical: 0,
                              ),
                              padding: WidgetStatePropertyAll(
                                EdgeInsets.symmetric(
                                  horizontal: 10.w,
                                  vertical: 2.h,
                                ),
                              ),
                              shape: WidgetStatePropertyAll(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                              ),
                              backgroundColor: WidgetStatePropertyAll(
                                AppTheme.color(primaryColor ? AppColors.buttonsBackground : AppColors.buttonsBackgroundSecondary),

                              ),
                            ),
                            onPressed: () {},
                            child: Text(
                              text,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontSize: fontSize.sp
                              ),
                            ),
                          );
  }
}
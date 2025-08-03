import 'package:cardy/core/helpers/app_icons.dart';
import 'package:cardy/core/locale/locale_keys.dart';
import 'package:cardy/core/themes/app_colors.dart';
import 'package:cardy/core/themes/app_theme.dart';
import 'package:cardy/core/widgets/buttons/app_text_button.dart';
import 'package:cardy/core/widgets/scaffold/app_scaffold.dart';
import 'package:cardy/views/select_lang/widgets/cardy_logo_widget.dart';
import 'package:cardy/views/select_lang/widgets/select_lang_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/utils.dart';

class SelectLangScreen extends StatelessWidget {
  const SelectLangScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Spacer(),
          CardyLogoWidget(),
          Column(
            children: [
              Text(
                LocaleKeys.welcomeToCardy.tr,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                LocaleKeys.yourWayToNeverForgetThings.tr,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
          SizedBox(height: 34.h),
          SelectLangContainer(),
          Spacer(),
          Divider(),
          SizedBox(height: 10.h),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 22.w),
            width: double.infinity,
            child: AppTextButton(text: LocaleKeys.getStarted.tr,fontSize: 24,)),
          SizedBox(height: 30.h),
        ],
      ),
    );
  }
}

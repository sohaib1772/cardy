import 'package:cardy/controllers/select_lang_controller.dart';
import 'package:cardy/core/helpers/app_icons.dart';
import 'package:cardy/core/locale/locale_keys.dart';
import 'package:cardy/core/themes/app_colors.dart';
import 'package:cardy/core/themes/app_theme.dart';
import 'package:cardy/core/widgets/buttons/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/utils.dart';

class SelectLangContainer extends StatefulWidget {
  const SelectLangContainer({super.key});

  @override
  State<SelectLangContainer> createState() => _SelectLangContainerState();
}

class _SelectLangContainerState extends State<SelectLangContainer>
    with TickerProviderStateMixin {
  final controller = Get.find<SelectLangController>();
  @override
  Widget build(BuildContext context) {
    return GetX(
      init: controller,

      builder: (_) => Padding(
        padding: EdgeInsets.symmetric(horizontal: 22.w),
        child: Container(
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            color: AppTheme.color(AppColors.cards),
          ),
          child: Column(
            children: [
              InkWell(
                onTap: () {
                  controller.toggleCollapse();
                },
                child: Row(
                  children: [
                    AppIcons(icon: AppIconsName.check),
                    SizedBox(width: 10.w),
                    Obx(
                      () => Text(
                        controller.selectedLang.value.tr,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    Spacer(),
                    controller.isSelectLang.value
                        ? AppTextButton(text: LocaleKeys.ok.tr,fontSize: 18,)
                        : AppIcons(
                            icon: controller.isCollapsed.value
                                ? AppIconsName.down
                                : AppIconsName.up,
                          ),
                  ],
                ),
              ),

              AnimatedSize(
                duration: Duration(milliseconds: 500),
                curve: Curves.fastLinearToSlowEaseIn,
                alignment: Alignment.topCenter,
                clipBehavior: Clip.antiAlias,
                child: ConstrainedBox(
                  constraints: controller.isCollapsed.value
                      ? BoxConstraints(maxHeight: 0)
                      : BoxConstraints(),
                  child: ClipRect(
                    child: Column(
                      children: [
                        Divider(),
                        InkWell(
                          onTap: () {
                            controller.toggleCollapse();
                            controller.selectLang("ar");
                          },
                          child: Row(
                            children: [
                              AppIcons(
                                icon: controller.selectedLang.value == "ar"
                                    ? AppIconsName.check
                                    : AppIconsName.uncheckBox,
                              ),
                              SizedBox(width: 10.w),
                              Text(
                                LocaleKeys.ar.tr,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20.h),
                        InkWell(
                          onTap: () {
                            controller.toggleCollapse();
                            controller.selectLang("en");
                          },
                          child: Row(
                            children: [
                              AppIcons(
                                icon: controller.selectedLang.value == "en"
                                    ? AppIconsName.check
                                    : AppIconsName.uncheckBox,
                              ),
                              SizedBox(width: 10.w),
                              Text(
                                LocaleKeys.en.tr,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

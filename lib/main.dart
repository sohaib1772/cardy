import 'package:cardy/core/injections/injection.dart';
import 'package:cardy/core/locale/app_locale.dart';
import 'package:cardy/core/router/app_router.dart';
import 'package:cardy/core/router/app_router_keys.dart';
import 'package:cardy/core/services/app_service.dart';
import 'package:cardy/core/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_utils/get_utils.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();
  await ScreenUtil.ensureScreenSize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(402, 874),
      minTextAdapt: true,
      splitScreenMode: true,

      builder: (_, child) {
        return GetMaterialApp(
          title: 'Cardy',
          theme: AppTheme.theme,
          debugShowCheckedModeBanner: false,
          locale: Get.locale,
          initialBinding: Injection(),
          translations: AppLocale(),
          getPages: AppRouter.pages,
          initialRoute: AppRouterKeys.selectLangScreen,
        );
      },
    );
  }
}

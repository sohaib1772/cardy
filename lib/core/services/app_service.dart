import 'dart:ui';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppService extends GetxService {
  Future<AppService> init() async {
    await setLang();
    return this;
  }

  Future<void> setLang() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    Get.locale = sharedPreferences.getString("lang") != null
        ? Locale(sharedPreferences.getString("lang")!)
        : Get.deviceLocale;
  }
}

initialServices() async {
  await Get.putAsync(() => AppService().init());
}

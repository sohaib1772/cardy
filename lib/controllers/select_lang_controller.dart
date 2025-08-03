import 'dart:ui';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SelectLangController extends GetxController{
  RxBool isCollapsed = true.obs;

  void toggleCollapse() => isCollapsed.value = !isCollapsed.value;
  RxString selectedLang = Get.locale?.languageCode == "en"? "English".obs:"العربية".obs;

  RxBool isSelectLang = false.obs;

  void selectLang(String lang)async{
    Get.updateLocale(Locale(lang));
    selectedLang.value = lang;
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setString("lang", lang);
    isSelectLang.value = true;
    print(selectedLang.value);
  
  }
}
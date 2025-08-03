import 'package:cardy/core/router/app_router_keys.dart';
import 'package:cardy/views/select_lang/select_lang_screen.dart';
import 'package:get/get_navigation/get_navigation.dart';

class AppRouter {
static  List<GetPage> pages = [
  GetPage(name: AppRouterKeys.selectLangScreen, page: () => SelectLangScreen()),
];
}
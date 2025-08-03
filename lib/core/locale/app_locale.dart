import 'package:cardy/core/locale/ar.dart';
import 'package:cardy/core/locale/en.dart';
import 'package:get/get_navigation/get_navigation.dart';

class AppLocale extends Translations{

  @override
  Map<String, Map<String, String>> get keys => {
    'ar':ar,
    'en':en,
  };

}
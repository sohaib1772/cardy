import 'package:cardy/controllers/select_lang_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

class Injection  extends Bindings{
  
@override
  void dependencies() {

    Get.lazyPut(()=> SelectLangController());
  }
}
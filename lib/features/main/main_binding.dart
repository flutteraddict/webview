import 'package:get/get.dart';

import 'main_page_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(MainPageController());
  }
}

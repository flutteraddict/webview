import 'package:get/get.dart';

import 'networking/controllers/main_controller.dart';

class Binding extends Bindings {
  @override
  void dependencies() {
    Get.put(MainController(), permanent: true);
  }
}

import 'package:get/get.dart';

import '../../../core/networking/controllers/main_controller.dart';
import '../../../routes/app_pages.dart';
import 'splash_state.dart';

class SplashController extends GetxController {
  MainController mainController = Get.find();
  final SplashState state = SplashState();

  navigate() async {
    await Future.delayed(const Duration(milliseconds: 500), () {
      Get.offAllNamed(Routes.MAIN);
    });
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
  }
}

import 'package:get/get.dart';

class MainState {
  MainState();

  final RxInt currentIndex = 0.obs;
  final Rx<String?> currentUrl = Rx<String?>(null);

  RxBool isWebLoading = RxBool(false);
  RxBool isSplashShown = RxBool(false);
}

import 'package:get/get.dart';
import '../../app_options.dart';
import 'main_state.dart';

class MainPageController extends GetxController {
  final MainState state = MainState();

  @override
  void onInit() {
    // Set initial URL based on AppOptions
    // Find the route for initialRoute or default to the first one
    var initialRoute = AppOptions.routes.firstWhere(
        (element) => element.name == AppOptions.initialRoute,
        orElse: () => AppOptions.routes.first);

    state.currentUrl.value = initialRoute.webUrl;

    super.onInit();
  }
}

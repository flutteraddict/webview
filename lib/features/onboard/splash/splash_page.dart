import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../gen/assets.gen.dart';
import 'splash_controller.dart';
import 'splash_state.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  _SplashPageState createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with WidgetsBindingObserver, TickerProviderStateMixin {
  final SplashController controller = Get.find<SplashController>();
  final SplashState state = Get.find<SplashController>().state;

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.black,
      statusBarBrightness:
          GetPlatform.isAndroid ? Brightness.dark : Brightness.dark,
      statusBarIconBrightness:
          GetPlatform.isAndroid ? Brightness.dark : Brightness.dark,
    ));
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _controller.forward().whenComplete(() {
      _controller.stop();
      return controller.navigate();
    });

    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: Colors.black,
        ),
        child: FadeTransition(
          opacity: _animation,
          child: Align(
            alignment: Alignment.center,
            child: Image.asset(
              Assets.launcher.appIcon3x.path,
              width: Get.height * 0.5,
              height: Get.height * 0.5,
            ),
          ),
        ),
      ),
    );
  }
}

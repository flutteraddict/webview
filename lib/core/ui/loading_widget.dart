import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../gen/assets.gen.dart';

class MyLoadingWidget extends StatefulWidget {
  final bool withPadding;

  const MyLoadingWidget({
    this.withPadding = false,
    super.key,
  });

  @override
  State<MyLoadingWidget> createState() => _MyLoadingWidgetState();
}

class _MyLoadingWidgetState extends State<MyLoadingWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height,
      alignment: Alignment.center,
      color: Colors.black,
      child: ScaleTransition(
        scale: Tween(begin: 0.6, end: 1.3).animate(_animation),
        child: Padding(
          padding: EdgeInsets.only(top: 20.h),
          child: Image.asset(
            Assets.launcher.appIcon3x.path,
            width: 100,
            height: 100,
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../app_options.dart';
import '../../core/networking/controllers/main_controller.dart';
import '../../theme/styles.dart';
import '../../utils/utlis.dart';
import 'more_logic.dart';

class MorePage extends StatelessWidget {
  MorePage({super.key});

  final MoreLogic logic = Get.put(MoreLogic());
  final mainController = Get.find<MainController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "more".tr,
          // You might want to move this to AppOptions too or keep translation
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        automaticallyImplyLeading: false,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(padding: EdgeInsets.all(16), children: [
              if (AppOptions.enableMoreScreen)
                ...AppOptions.moreScreenItems.map((item) {
                  return Column(
                    children: [
                      settingItem(context, item.title, click: () {
                        if (item.isExternal) {
                          Utils.customLaunch(item.routeName);
                        } else {
                          // Navigate to webview route
                          // We need to find the route in AppOptions to get the URL
                          try {
                            final route = AppOptions.routes
                                .firstWhere((r) => r.name == item.routeName);
                            // We can use Get.toNamed(Routes.WEBVIEW) with args
                            // OR directly using our generic route logic if mapped in AppPages

                            // Note: If using MainPage as shell, we might just want to update the current URL?
                            // But typically "More" items open a NEW screen or stack.
                            // Let's use Get.toNamed(item.routeName) which implies we generated pages for them.
                            Get.toNamed(item.routeName);
                          } catch (e) {
                            debugPrint("Route not found: ${item.routeName}");
                          }
                        }
                      }),
                      Divider(
                        color: AppOptions.primaryColor,
                        height: 1,
                        thickness: .5,
                      ),
                    ],
                  );
                }).toList(),
            ]),
          ),
          Obx(() => Padding(
                padding: const EdgeInsets.only(bottom: 25),
                child: tocaanWidget(context, mainController.packageInfo.value),
              )),
        ],
      ),
    );
  }

  Widget settingItem(BuildContext context, String title,
      {VoidCallback? click, Color? bgColor}) {
    return InkWell(
      onTap: click,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.transparent,
        ),
        child: Row(
          children: [
            Expanded(
                child: Text(
              title,
              style: MyTextStyle.myBlackBoldSubTitle.copyWith(
                  color: bgColor != null ? Colors.white : Colors.black),
            )),
            Icon(
              Icons.arrow_forward_ios,
              color: AppOptions.primaryColor,
              size: 15,
            )
          ],
        ),
      ),
    );
  }

  Widget tocaanWidget(BuildContext context, PackageInfo? packageInfo) {
    return InkWell(
      onTap: () {
        Utils.customLaunch("https://tocaan.com");
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(
              "V ${packageInfo?.version ?? ""}",
              style: MyTextStyle.myBlackSubTitle.copyWith(
                color: AppOptions.primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

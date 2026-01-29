import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../app_options.dart';
import '../../core/ui/loading_widget.dart';
import '../../theme/styles.dart';
import '../../utils/utlis.dart';
import 'main_page_controller.dart';
import '../more/more_view.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  MainNavigationPageState createState() => MainNavigationPageState();
}

class MainNavigationPageState extends State<MainPage>
    with TickerProviderStateMixin {
  final MainPageController mainNavigationController = Get.find();
  var state = Get.find<MainPageController>().state;
  late final WebViewController _webViewController;

  @override
  void initState() {
    super.initState();

    final params = const PlatformWebViewControllerCreationParams();
    final controller = WebViewController.fromPlatformCreationParams(params);

    controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) =>
              debugPrint('WebView loading: $progress%'),
          onPageStarted: (String url) {
            state.isWebLoading.value = true;
            debugPrint('Page started: $url');
          },
          onPageFinished: (String url) {
            state.isWebLoading.value = false;
            debugPrint('Page finished: $url');
          },
          onWebResourceError: (WebResourceError error) {
            state.isWebLoading.value = false;
            debugPrint('Error: ${error.description}');
          },
          onNavigationRequest: (NavigationRequest request) {
            // Handle external links logic here if needed
            if (LinkUtils.isExternalUrl(request.url)) {
              Utils.customLaunch(request.url);
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
          onUrlChange: (UrlChange change) =>
              debugPrint('URL changed: ${change.url}'),
        ),
      )
      ..addJavaScriptChannel('Toaster', onMessageReceived: (message) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(message.message)));
      })
      ..loadRequest(Uri.parse(state.currentUrl.value ?? ""));

    _webViewController = controller;

    // Listen to URL changes to update WebView
    ever(state.currentUrl, (String? url) {
      if (url != null && url.isNotEmpty) {
        _webViewController.loadRequest(Uri.parse(url));
      }
    });

    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: AppOptions.primaryColor,
      systemNavigationBarColor: Colors.white,
    ));
  }

  // Simplified external URL check
  // You might want to move this utility elsewhere if used often

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      bottomNavigationBar: AppOptions.enableBottomNav
          ? Obx(() {
              return BottomNavigationBar(
                items: _getNavigationItems(),
                currentIndex: state.currentIndex.value,
                backgroundColor: Colors.black,
                elevation: 2,
                onTap: (index) {
                  _onItemTapped(index);
                },
                type: BottomNavigationBarType.fixed,
                selectedItemColor: AppOptions.accentColor,
                unselectedItemColor: Colors.grey,
              );
            })
          : null,
      body: SafeArea(
        child: Stack(
          children: [
            // If the current index corresponds to "More", show MorePage
            // Otherwise show WebView
            Obx(() {
              if (AppOptions.enableBottomNav &&
                  state.currentIndex.value < AppOptions.bottomNavItems.length &&
                  AppOptions
                          .bottomNavItems[state.currentIndex.value].routeName ==
                      '/more') {
                return MorePage();
              }
              return WebViewWidget(controller: _webViewController);
            }),

            Obx(() => Visibility(
                  visible: state.isWebLoading.value,
                  child: Container(
                    color: Colors.white,
                    alignment: Alignment.center,
                    child: MyLoadingWidget(
                      withPadding: true,
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }

  void _onItemTapped(int index) {
    state.currentIndex.value = index;
    if (index < AppOptions.bottomNavItems.length) {
      final item = AppOptions.bottomNavItems[index];
      if (item.routeName == '/more') {
        // Just switch state, build method handles showing MorePage
      } else {
        // It's a web route, update URL
        // Find route in AppOptions.routes
        try {
          final route =
              AppOptions.routes.firstWhere((r) => r.name == item.routeName);
          state.currentUrl.value = route.webUrl;
        } catch (e) {
          debugPrint("Route not found for ${item.routeName}");
        }
      }
    }
  }

  List<BottomNavigationBarItem> _getNavigationItems() {
    return AppOptions.bottomNavItems.map((item) {
      return BottomNavigationBarItem(
        label: item.title,
        icon: _buildIcon(item.iconPath, item.title, false),
        activeIcon: _buildIcon(item.iconPath, item.title, true),
      );
    }).toList();
  }

  Widget _buildIcon(String path, String label, bool isActive) {
    // Logic to load icon from path (svg or asset)
    // For now assuming SVG based on existing code
    if (path.endsWith('.svg')) {
      return SvgPicture.asset(
        path,
        color: isActive ? AppOptions.accentColor : Colors.grey,
        width: 24.r,
        height: 24.r,
        fit: BoxFit.fill,
      );
    } else {
      // Fallback or Image.asset
      return Icon(Icons.star); // Placeholder
    }
  }
}

class LinkUtils {
  static bool isExternalUrl(String url) {
    return ["https://api.whatsapp.com", "instagram", "facebook"]
        .any(url.contains);
  }
}

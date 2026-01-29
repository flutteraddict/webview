import 'dart:developer';

import 'package:url_launcher/url_launcher.dart';

class Utils {
  static Future<void> customLaunch(String command) async {
    final uri = Uri.parse(command);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      log('Could not launch $command');
    }
  }
}

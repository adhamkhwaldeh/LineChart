import 'package:flutter/services.dart';
// import 'package:flutter_statusbarcolor_ns/flutter_statusbarcolor_ns.dart';
import 'package:status_bar_control/status_bar_control.dart';

class FlutterStatusBarColorHelper {
  static void setColor(Color color) {
    bool isWhite = color.computeLuminance() <= 0.5;
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: color,
        statusBarIconBrightness: isWhite ? Brightness.light : Brightness.dark,
        statusBarBrightness: isWhite ? Brightness.dark : Brightness.light,
        systemNavigationBarColor: color,
        systemNavigationBarIconBrightness: isWhite
            ? Brightness.light
            : Brightness.dark,
      ),
    );

    StatusBarControl.setColor(color, animated: false);
    StatusBarControl.setStyle(
      isWhite ? StatusBarStyle.LIGHT_CONTENT : StatusBarStyle.DARK_CONTENT,
    );
    StatusBarControl.setNavigationBarColor(color, animated: false);
    StatusBarControl.setNavigationBarStyle(
      isWhite ? NavigationBarStyle.LIGHT : NavigationBarStyle.DARK,
    );
    StatusBarControl.setFullscreen(false);
    // FlutterStatusbarcolor.setStatusBarColor(color);
    // FlutterStatusbarcolor.setStatusBarWhiteForeground(isWhite);
    // FlutterStatusbarcolor.setNavigationBarColor(color);
    // FlutterStatusbarcolor.setNavigationBarWhiteForeground(isWhite);
  }
}

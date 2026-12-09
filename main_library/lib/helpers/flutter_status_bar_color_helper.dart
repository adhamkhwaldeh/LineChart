import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FlutterStatusBarColorHelper {
  static void setColor(Color color) {
    bool isWhite = color.computeLuminance() <= 0.5;
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: color,
        statusBarIconBrightness: isWhite ? Brightness.light : Brightness.dark,
        statusBarBrightness: isWhite ? Brightness.dark : Brightness.light,
        systemNavigationBarColor: color,
        systemNavigationBarIconBrightness: isWhite ? Brightness.light : Brightness.dark,
      ),
    );
  }
}

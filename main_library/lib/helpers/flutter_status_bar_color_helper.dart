import 'package:flutter/material.dart';
import 'package:flutter_statusbarcolor_ns/flutter_statusbarcolor_ns.dart';

class FlutterStatusBarColorHelper {
  static setColor(Color color) {
    FlutterStatusbarcolor.setStatusBarColor(color);
    bool isWhite =
        color.computeLuminance() <= 0.5; //false; ? Colors.black : Colors.white;
    FlutterStatusbarcolor.setStatusBarWhiteForeground(isWhite);
    FlutterStatusbarcolor.setNavigationBarColor(color);
    FlutterStatusbarcolor.setNavigationBarWhiteForeground(isWhite);
  }
}

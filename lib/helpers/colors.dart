import 'package:flutter/material.dart';

class AppColors {
  static final primaryColorNotifier = ValueNotifier<Color>(
      Color.fromARGB(255, 29, 115, 190)); // initialize with a default color
  static var primary = primaryColorNotifier.value;

  static void updatePrimaryColor(List<int> colorArray) {
    final List<dynamic> colorList =
        colorArray.map((c) => int.parse(c.toString())).toList();
    primary = Color.fromRGBO(
        colorList[0], colorList[1], colorList[2], colorList[3].toDouble());
    print(primary);
  }

  static const success = const Color(0xFF26F837);
  static const fail = const Color(0xFFFF293A);
  static const red = {
    "light": Color(0xFFcf625f),
    "dark": Color(0xFFa10000),
  };
  static const blue = {
    "light": Color(0xFF454eff),
    "dark": Color(0xFF000b8a),
    'bgGradient': Color(0xFFf2f3ff),
    'bgGradientLight': Color(0xFFf5f6ff),
  };
  static const orange = {
    "light": Color(0xFFff7b29),
  };
  static const gray = {
    "dark": Color(0xFF565656),
    "darker": Color(0xFF292929),
  };
  static const cyan = {
    'light': Color(0xFF5ae0f0)
  };
  static const green = {
    'dark': Color(0xFF00c46f)
  };
}

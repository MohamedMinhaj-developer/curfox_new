import 'package:flutter/material.dart';

class AppConfig extends InheritedWidget {
  AppConfig({required this.appDisplayName, required this.appLogo, required Widget child}) : super(child: child);

  final String appDisplayName;
  final String appLogo;

  static AppConfig? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<AppConfig>();
  }

  @override
  bool updateShouldNotify(InheritedWidget oldWidget) => false;
}

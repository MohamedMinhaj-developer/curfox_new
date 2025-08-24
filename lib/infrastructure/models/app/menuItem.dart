import 'package:flutter/material.dart';

class MenuItem {
  String itemName;
  IconData icon;
  double iconSize;
  Color? color;
  Function onTap;
  MenuItem({required this.icon, required this.iconSize, required this.itemName, required this.color, required this.onTap});
}
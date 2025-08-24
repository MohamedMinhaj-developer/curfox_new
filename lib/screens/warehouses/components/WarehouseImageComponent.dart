import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class WarehouseImageComponent extends StatelessWidget {
  const WarehouseImageComponent({Key? key, this.screenWidth = 0.4}) : super(key: key);
  final double screenWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20),
      width: MediaQuery.of(context).orientation == Orientation.portrait ? MediaQuery.of(context).size.width * screenWidth : MediaQuery.of(context).size.width * 0.2,
      height: MediaQuery.of(context).orientation == Orientation.portrait ? MediaQuery.of(context).size.width * screenWidth : MediaQuery.of(context).size.width * 0.2,
      child: Lottie.asset(
        'assets/animations/warehouse.json',
      ),
    );
  }
}

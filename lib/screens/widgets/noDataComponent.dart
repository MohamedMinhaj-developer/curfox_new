import 'package:curfox/helpers/constants.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class NoDataComponent extends StatelessWidget {
  const NoDataComponent({Key? key, this.orderStatusKey = 'All', required this.animationFile, this.text = ''}) : super(key: key);
  final String orderStatusKey;
  final String animationFile;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: MediaQuery.of(context).orientation==Orientation.portrait?MediaQuery.of(context).size.width * 0.7:MediaQuery.of(context).size.width * 0.3,
              height: MediaQuery.of(context).orientation==Orientation.portrait?MediaQuery.of(context).size.width * 0.7:MediaQuery.of(context).size.width * 0.3,
              child: Lottie.asset(
                'assets/animations/$animationFile.json',
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(20, 30, 20, 30),
              child: Text(
                text != ''? text : 'You have no ${orderStatusKey != "All" ? Constants.orderStatusMap[orderStatusKey]!['name'].toString().toLowerCase()+" ":""}order items'.toUpperCase(),
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:curfox/helpers/colors.dart';
import 'package:flutter/material.dart';

class ReceivedAtDestination extends StatelessWidget {
  const ReceivedAtDestination({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "RECEIVED-D",
                style: TextStyle(color: AppColors.cyan['light'], fontSize: 35, fontWeight: FontWeight.w900),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

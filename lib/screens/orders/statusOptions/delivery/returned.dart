import 'package:curfox/helpers/colors.dart';
import 'package:flutter/material.dart';

class Returned extends StatelessWidget {
  const Returned({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            "RETURNED",
            style: TextStyle(color: AppColors.red['light'], fontSize: 35, fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}

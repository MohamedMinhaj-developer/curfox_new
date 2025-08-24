import 'package:flutter/material.dart';
import 'package:curfox/helpers/colors.dart';

class CircleDone extends StatelessWidget {
  const CircleDone({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 55,
      height: 55,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 8,
            offset: Offset(1, 1),
          ),
        ],
      ),
      child: Icon(
        Icons.done,
        color: AppColors.primary,
        size: 35,
      ),
    );
  }
}

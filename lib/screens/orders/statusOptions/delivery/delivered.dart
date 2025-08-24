import 'package:curfox/helpers/colors.dart';
import 'package:curfox/screens/orders/components/circleDone.dart';
import 'package:flutter/material.dart';

class Delivered extends StatefulWidget {
  const Delivered({Key? key}) : super(key: key);

  @override
  _DeliveredState createState() => _DeliveredState();
}

class _DeliveredState extends State<Delivered> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        children: [
          Text(
            "DELIVERED",
            style: TextStyle(color: AppColors.primary, fontSize: 35, fontWeight: FontWeight.w900),
          ),
          Spacer(),
          CircleDone(),
        ],
      ),
    );
  }
}

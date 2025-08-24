import 'package:curfox/helpers/colors.dart';
import 'package:curfox/screens/orders/components/circleDone.dart';
import 'package:flutter/material.dart';

class PartialDelivery extends StatelessWidget {
  const PartialDelivery({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.orange['light'],
              borderRadius: BorderRadius.all(Radius.circular(5)),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  blurRadius: 8,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: Text(
              "PARTIAL DELIVERY",
              style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Delivered",
                style: TextStyle(color: AppColors.primary, fontSize: 35, fontWeight: FontWeight.w900),
              ),
              CircleDone(),
            ],
          ),
        ],
      ),
    );
  }
}

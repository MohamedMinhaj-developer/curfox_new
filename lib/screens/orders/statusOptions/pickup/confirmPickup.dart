import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/screens/orders/mixins/commonFunctions.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';

class ConfirmPickup extends StatelessWidget {
  const ConfirmPickup({Key? key, required this.waybillNo, required this.refresh, this.progress}) : super(key: key);
  final String waybillNo;
  final Function refresh;
  final dynamic progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Text(
            "PENDING",
            style: TextStyle(color: Colors.black, fontSize: 30, fontWeight: FontWeight.w900),
          ),
          RoundedButton(
              text: 'CONFIRM PICKUP',
              buttonColor: AppColors.primary,
              onPressed: () async {
                updateOrderStatus(context, [waybillNo], Constants.orderKeys['pickedUp']!, "Order picked up", progress, refresh: refresh, otherDetails: {}, onSuccess: () {});
              })
        ],
      ),
    );
  }
}

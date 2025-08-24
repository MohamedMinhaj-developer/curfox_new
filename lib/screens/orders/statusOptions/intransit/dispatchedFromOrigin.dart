import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/screens/orders/mixins/commonFunctions.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';

class DispatchedFromOrigin extends StatelessWidget {
  const DispatchedFromOrigin({Key? key, required this.waybillNo, required this.refresh, this.progress}) : super(key: key);
  final String waybillNo;
  final Function refresh;
  final dynamic progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "DISPATCH-F-O",
                style: TextStyle(color: AppColors.primary, fontSize: 35, fontWeight: FontWeight.w900),
              ),
            ],
          ),
          Row(
            children: [
              RoundedButton(
                  text: 'RECEIVE',
                  buttonColor: AppColors.cyan['light']!,
                  onPressed: () {
                    updateOrderStatus(context, [waybillNo], Constants.orderKeys['receivedAtDestination']!, "Order received", progress, refresh: refresh, otherDetails: {}, onSuccess: () {});
                  }),
              Spacer(),
            ],
          )
        ],
      ),
    );
  }
}

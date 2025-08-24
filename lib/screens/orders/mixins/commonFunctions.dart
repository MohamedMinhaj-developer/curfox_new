import 'package:flutter/material.dart';
import 'package:curfox/infrastructure/services/orderService.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';

void updateOrderStatus(BuildContext context, List<String> waybills, String orderKey, String successMessage, dynamic progress,
    {dynamic refresh = false, required dynamic otherDetails, dynamic signature, required Function onSuccess}) async {
  try {
    try {
      progress.show();
    } catch (e) {
      print("Error in oder: $e");
    }
    String? message;
    if(signature == null){
      message = await OrderService.updateStatus(waybills, orderKey, otherDetails);
    }else{
      message = await OrderService.deliverOrder(waybills, orderKey, otherDetails, signature);
    }
    try {
      progress.dismiss();
    } catch (e) {
      print("Error in oder: $e");
    }
    if (message == "Success") {
      await showCoolAlert(context, true, successMessage);
      if (refresh != false) {
        refresh();
      }
      onSuccess();
    } else {
      await showCoolAlert(context, false, message!);
    }
  } catch (e) {
    print("Error in oder: $e");
    try {
      progress.dismiss();
    } catch (e) {}
    await showCoolAlert(context, false, e.toString());
  }
}

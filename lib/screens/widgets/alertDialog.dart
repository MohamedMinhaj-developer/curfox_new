import 'package:curfox/helpers/colors.dart';
import 'package:flutter/material.dart';
import 'package:cool_alert/cool_alert.dart';

Future showCoolAlert(BuildContext context, bool success, String alertMessage, { autoCloseDuration = 1900 }) async {
  await CoolAlert.show(
    context: context,
    text: alertMessage,
    title: "",
    autoCloseDuration: Duration(milliseconds: success ? autoCloseDuration : 1800),
    backgroundColor: Colors.transparent,
    lottieAsset: "assets/animations/${success ? "success" : "error"}.json",
    iconHeight: success ? 140 : 120,
    loopAnimation: false,
    type: CoolAlertType.success,
  );
}

Future showConfirmDialog(BuildContext context, Function onConfirm) async {
  await CoolAlert.show(
    context: context,
    text: "Are You Sure?",
    title: "",
    backgroundColor: Colors.transparent,
    lottieAsset: "assets/animations/question.json",
    iconHeight: 150,
    loopAnimation: true,
    type: CoolAlertType.confirm,
    onConfirmBtnTap: () {
      onConfirm();
    },
    confirmBtnText: "Yes",
    confirmBtnColor: AppColors.primary,
    onCancelBtnTap: () => Navigator.of(context).pop(),
    showButtons: true,
  );
}

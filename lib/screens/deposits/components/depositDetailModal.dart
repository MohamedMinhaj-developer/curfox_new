import 'dart:convert';

import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/mixins.dart';
import 'package:curfox/infrastructure/services/financeService.dart';
import 'package:curfox/screens/deposits/depositList.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class DepositDetailModal extends StatefulWidget {
  const DepositDetailModal({Key? key, required this.selectedWaybills}) : super(key: key);
  final List<String> selectedWaybills;

  @override
  _DepositDetailModalState createState() => _DepositDetailModalState();
}

class _DepositDetailModalState extends State<DepositDetailModal> {
  late Future<dynamic> future;
  dynamic progress;

  @override
  void initState() {
    super.initState();
    future = FinanceService.fetchSelectedWaybillData(widget.selectedWaybills);
  }

  Widget buildInfoRow(String title, String value, {boldText = false}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(29, 0, 29, 0),
      child: Row(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black, fontWeight: boldText ? FontWeight.bold : FontWeight.w500, fontSize: 15),
          ),
          Spacer(),
          Text(
            value,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black, fontWeight: boldText ? FontWeight.bold : FontWeight.w500, fontSize: 15),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
      contentPadding: EdgeInsets.zero,
      content: Container(
        height: MediaQuery.of(context).orientation == Orientation.portrait ? 260 : MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white,
              AppColors.blue['bgGradient']!,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.all(
            Radius.circular(10.0),
          ),
        ),
        child: ProgressHUD(
          child: Builder(builder: (BuildContext context) {
            progress = ProgressHUD.of(context);
            return FutureBuilder(
              future: future,
              builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
                if (snapshot.hasData) {
                  return Center(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(height: 5),
                          buildInfoRow('Total Order Count', '${widget.selectedWaybills.length}'),
                          SizedBox(height: 5),
                          buildInfoRow('Total Collected COD', '${numberWithCommas(snapshot.data['data']['total_collected_cod'])}'),
                          SizedBox(height: 5),
                          buildInfoRow('Total Rider Commission', '${numberWithCommas(snapshot.data['data']['rider_commission'])}'),
                          SizedBox(height: 5),
                          buildInfoRow('NET Payable', '${numberWithCommas(snapshot.data['data']['net_payable'])}', boldText: true),
                          Container(
                            width: MediaQuery.of(context).size.width,
                            margin: EdgeInsets.fromLTRB(28, 0, 28, 0),
                            child: RoundedButton(
                              text: 'Generate',
                              buttonColor: AppColors.primary,
                              horizontalPadding: 45,
                              borderRadius: 10,
                              onPressed: () async {
                                progress.show();
                                String? cachedUserData = await CacheService.getUserData();
                                dynamic userData = jsonDecode(cachedUserData!);
                                String res = await FinanceService.createDeposit(widget.selectedWaybills, userData['id']!);
                                progress.dismiss();
                                if (res == 'Success') {
                                  await showCoolAlert(context, true, 'Deposit Generated Successfully');
                                  Navigator.of(context).pop();
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => DepositList()));
                                } else {
                                  await showCoolAlert(context, false, res);
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                } else {
                  return LoadingIndicator();
                }
              },
            );
          }),
        ),
      ),
    );
  }
}

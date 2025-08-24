import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/infrastructure/models/data/reason.dart';
import 'package:curfox/infrastructure/services/resourceService.dart';
import 'package:curfox/screens/orders/mixins/commonFunctions.dart';
import 'package:curfox/screens/widgets/customDropdown.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import '../components/layout.dart';

class OrderReturn extends StatefulWidget {
  const OrderReturn({Key? key, required this.waybillNos, required this.refresh}) : super(key: key);
  final List<String> waybillNos;
  final Function refresh;

  @override
  _OrderReturnState createState() => _OrderReturnState();
}

class _OrderReturnState extends State<OrderReturn> {
  late Future<List<Reason>> future;
  dynamic progress;
  String selectedReason = "";

  @override
  void initState() {
    super.initState();
    future = ResourceService.fetchReasonList('key_15');
  }

  @override
  Widget build(BuildContext context) {
    return ProgressHUD(
      child: Builder(
        builder: (context) {
          progress = ProgressHUD.of(context);
          return OrderDetailLayout(
            appBarTitle: "RETURN",
            imgFromTop: 280,
            onBackPressed: () {
              Navigator.of(context).pop();
            },
            child: FutureBuilder(
                future: future,
                builder: (BuildContext context, AsyncSnapshot<List<Reason>> snapshot) {
                  if (snapshot.hasData) {
                    return Container(
                      height: 280,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Reason",
                            style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.w800),
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          CustomDropdown(
                            selectedValue: selectedReason != "" ? selectedReason : null,
                            itemList: snapshot.data?.map<DropdownMenuItem<String>>((Reason value) {
                              return DropdownMenuItem<String>(
                                value: value.name,
                                child: Container(
                                  width: 180,
                                  child: Text(
                                    value.name,
                                    style: TextStyle(color: Colors.black, fontSize: 16),
                                  ),
                                ),
                              );
                            }).toList(),
                            hint: "Select Reason",
                            onChanged: (value) {
                              setState(() {
                                selectedReason = value!;
                              });
                            },
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          RoundedButton(
                            text: 'SUBMIT',
                            buttonColor: AppColors.red['light']!,
                            onPressed: () {
                              updateOrderStatus(
                                context,
                                widget.waybillNos,
                                Constants.orderKeys['returned']!,
                                "Order returned",
                                progress,
                                refresh: widget.refresh,
                                otherDetails: {
                                  "reason": selectedReason,
                                },
                                onSuccess: () {
                                  Navigator.of(context).pop();
                                },
                              );
                            },
                            horizontalPadding: 50,
                          )
                        ],
                      ),
                    );
                  } else {
                    return LoadingIndicator();
                  }
                }),
          );
        },
      ),
    );
  }
}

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


class OrderDeliveryPartial extends StatefulWidget {
  const OrderDeliveryPartial({Key? key, required this.waybillNos, required this.refresh}) : super(key: key);
  final List<String> waybillNos;
  final Function refresh;

  @override
  _OrderDeliveryPartialState createState() => _OrderDeliveryPartialState();
}

class _OrderDeliveryPartialState extends State<OrderDeliveryPartial> {
  TextEditingController _codController = new TextEditingController();
  late Future<List<Reason>> future;
  dynamic progress;
  String selectedReason = "";

  @override
  void initState() {
    super.initState();
    future = ResourceService.fetchReasonList('key_14');
  }

  @override
  void dispose() {
    super.dispose();
    _codController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ProgressHUD(
      child: Builder(
        builder: (context) {
          progress = ProgressHUD.of(context);
          return OrderDetailLayout(
            appBarTitle: "PARTIAL DELIVERY",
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
                            "COD(Rs.)",
                            style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.w800),
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          Container(
                            width: MediaQuery.of(context).size.width * 0.65,
                            child: TextField(
                              controller: _codController,
                              decoration: InputDecoration(
                                contentPadding: EdgeInsets.fromLTRB(25, 10, 25, 10),
                                enabledBorder: const OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(10)),
                                  borderSide: const BorderSide(
                                    color: Colors.black,
                                  ),
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(10)),
                                  borderSide: const BorderSide(
                                    color: Colors.black,
                                  ),
                                ),
                                hintStyle: TextStyle(color: Colors.black.withOpacity(0.67), fontSize: 16),
                                hintText: 'Enter collected COD',
                              ),
                              style: TextStyle(color: Colors.black.withOpacity(0.85), fontSize: 16),
                            ),
                          ),
                          SizedBox(height: 30),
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
                          RoundedButton(
                            text: 'SUBMIT',
                            buttonColor: AppColors.orange['light']!,
                            onPressed: () {
                              updateOrderStatus(
                                context,
                                widget.waybillNos,
                                Constants.orderKeys['partiallyDelivered']!,
                                "Order partially delivered",
                                progress,
                                refresh: widget.refresh,
                                otherDetails: {
                                  "collected_cod": int.parse(_codController.text),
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

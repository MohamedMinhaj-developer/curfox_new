import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/screens/orders/mixins/commonFunctions.dart';
import 'package:curfox/screens/orders/statusUpdate/delivery.dart';
import 'package:curfox/screens/orders/statusUpdate/partialDelivery.dart';
import 'package:curfox/screens/orders/statusUpdate/return.dart';
import 'package:curfox/screens/widgets/customDropdown.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class OrderUpdateDialog extends StatefulWidget {
  const OrderUpdateDialog({Key? key, required this.orderStatusKey, required this.selectedWaybills, required this.refresh}) : super(key: key);
  final String orderStatusKey;
  final List<String> selectedWaybills;
  final Function refresh;

  @override
  _OrderUpdateDialogState createState() => _OrderUpdateDialogState();
}

class _OrderUpdateDialogState extends State<OrderUpdateDialog> {
  String selectedStatus = "";
  List<String> actions = [];

  @override
  void initState() {
    super.initState();
    actions = Constants.orderStatusMap[widget.orderStatusKey]!['possibleActions'] as List<String>;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
      contentPadding: EdgeInsets.zero,
      content: Container(
        height: MediaQuery.of(context).orientation == Orientation.portrait ? 500 : MediaQuery.of(context).size.height,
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
            borderRadius: BorderRadius.all(Radius.circular(10.0))),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: MediaQuery.of(context).orientation == Orientation.portrait ? MediaQuery.of(context).size.width * 0.7 : MediaQuery.of(context).size.width * 0.3,
                  height: MediaQuery.of(context).orientation == Orientation.portrait ? MediaQuery.of(context).size.width * 0.7 : MediaQuery.of(context).size.width * 0.3,
                  child: Lottie.asset(
                    'assets/animations/choose.json',
                  ),
                ),
                CustomDropdown(
                  selectedValue: selectedStatus != "" ? selectedStatus : null,
                  itemList: actions.map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(
                        Constants.orderStatusMap[value]!['name'].toString()[0] + Constants.orderStatusMap[value]!['name'].toString().toLowerCase().substring(1),
                        style: TextStyle(color: Colors.black, fontSize: 16),
                      ),
                    );
                  }).toList(),
                  hint: "Select status",
                  onChanged: (value) {
                    setState(() {
                      selectedStatus = value!;
                    });
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                RoundedButton(
                    text: 'UPDATE',
                    buttonColor: AppColors.primary,
                    horizontalPadding: 45,
                    onPressed: () {
                      if (selectedStatus != "") {
                        if (selectedStatus == 'key_7' || selectedStatus == 'key_13') {
                          Navigator.of(context).pop();
                          Navigator.push(
                              context,
                              new MaterialPageRoute(
                                  builder: (context) => OrderDelivery(
                                        waybillNos: widget.selectedWaybills,
                                        refresh: widget.refresh,
                                        deliveryKey: selectedStatus,
                                      )));
                        } else if (selectedStatus == 'key_14') {
                          Navigator.of(context).pop();
                          Navigator.push(context, new MaterialPageRoute(builder: (context) => OrderDeliveryPartial(waybillNos: widget.selectedWaybills, refresh: widget.refresh)));
                        } else if(selectedStatus == 'key_15') {
                          Navigator.of(context).pop();
                          Navigator.push(context, new MaterialPageRoute(builder: (context) => OrderReturn(waybillNos: widget.selectedWaybills, refresh: widget.refresh)));
                        } else {
                          updateOrderStatus(context, widget.selectedWaybills, selectedStatus, "Orders updated successfully", false, refresh: widget.refresh, otherDetails: {}, onSuccess: () {
                            Navigator.of(context).pop();
                          });
                        }
                      }
                    }),
                SizedBox(
                  height: 40,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

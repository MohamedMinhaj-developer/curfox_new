import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/infrastructure/models/data/order.dart';
import 'package:curfox/screens/orders/orderDetails.dart';
import 'package:curfox/screens/orders/remarks/orderRemarks.dart';
import 'package:flutter/material.dart';

class OrderRow extends StatefulWidget {
  const OrderRow({Key? key, required this.order, this.showDetailedInfo = false, required this.submitSelected, required this.selectedWaybills, required this.setSelectedWaybills}) : super(key: key);
  final Order order;
  final bool showDetailedInfo;
  final bool submitSelected;
  final List<String> selectedWaybills;
  final Function setSelectedWaybills;

  @override
  _OrderRowState createState() => _OrderRowState();
}

class _OrderRowState extends State<OrderRow> {
  @override
  Widget build(BuildContext context) {
    String key = widget.order.status.key!;
    dynamic status = Constants.orderStatusMap[key]?['name'];
    dynamic statusColor = Constants.orderStatusMap[key]?['color'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedContainer(
          duration: Duration(milliseconds: 200),
          width: widget.submitSelected ? 60 : 0,
          child: Center(
            child: GestureDetector(
              onTap: () {
                if (widget.selectedWaybills.contains(widget.order.waybillNo)) {
                  widget.selectedWaybills.remove(widget.order.waybillNo);
                } else {
                  widget.selectedWaybills.add(widget.order.waybillNo);
                }
                widget.setSelectedWaybills(widget.selectedWaybills);
              },
              child: AnimatedContainer(
                width: 35,
                height: 35,
                duration: Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: widget.selectedWaybills.contains(widget.order.waybillNo) ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      blurRadius: 8,
                      offset: Offset(1, 1),
                    ),
                  ],
                ),
                child: widget.submitSelected
                    ? Icon(
                        Icons.check,
                        color: widget.selectedWaybills.contains(widget.order.waybillNo) ? Colors.white : Colors.black,
                      )
                    : Container(),
              ),
            ),
          ),
        ),
        AnimatedContainer(
          duration: Duration(milliseconds: 200),
          width: widget.submitSelected ? MediaQuery.of(context).size.width - 60 : MediaQuery.of(context).size.width,
          child: GestureDetector(
            onTap: () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => OrderDetail(orderID: widget.order.id)));
            },
            child: AnimatedContainer(
              duration: Duration(milliseconds: 200),
              margin: EdgeInsets.only(left: !widget.submitSelected ? 20 : 0, top: 10, right: 20, bottom: 10),
              width: double.infinity,
              height: widget.showDetailedInfo ? 80 : 50,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.white,
                    AppColors.blue['bgGradientLight']!,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 12,
                    offset: Offset(0, 2),
                  ),
                ],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Padding(
                      padding: EdgeInsets.only(left: 20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FittedBox(
                            fit: BoxFit.fitWidth,
                            child: Text(
                              widget.order.waybillNo,
                              style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 17),
                            ),
                          ),
                          FittedBox(
                            fit: BoxFit.fitWidth,
                            child: Text(
                              widget.order.customerName,
                              style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600, fontSize: 13),
                            ),
                          ),
                          widget.showDetailedInfo
                              ? Padding(
                                  padding: const EdgeInsets.fromLTRB(0, 2, 0, 0),
                                  child: FittedBox(
                                    child: Text(
                                      widget.order.customerAddress,
                                      style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600, fontSize: 13),
                                    ),
                                  ),
                                )
                              : Container(),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(
                      padding: EdgeInsets.only(left: 10, right: 10),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(context, new MaterialPageRoute(builder: (context) => OrderReviews(orderID: widget.order.id)));
                        },
                        child: Icon(
                          Icons.chat,
                          color: widget.order.remarks != 0 ? AppColors.primary : Colors.black,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Container(
                      height: double.infinity,
                      decoration: BoxDecoration(
                        color: statusColor,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(10),
                          bottomRight: Radius.circular(10),
                          topLeft: Radius.circular(3),
                          bottomLeft: Radius.circular(3),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          status,
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14.5),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/helpers/stateHelpers.dart';
import 'package:curfox/infrastructure/models/data/order.dart';
import 'package:curfox/infrastructure/services/orderService.dart';
import 'package:curfox/screens/orders/components/customerInformation.dart';
import 'package:curfox/screens/orders/components/layout.dart';
import 'package:curfox/screens/orders/orderList.dart';
import 'package:curfox/screens/orders/remarks/orderRemarks.dart';
import 'package:curfox/screens/orders/statusOptions/delivery/delivered.dart';
import 'package:curfox/screens/orders/statusOptions/delivery/deliveryPending.dart';
import 'package:curfox/screens/orders/statusOptions/delivery/partialDelivery.dart';
import 'package:curfox/screens/orders/statusOptions/delivery/returned.dart';
import 'package:curfox/screens/orders/statusOptions/intransit/dispatchedFromOrigin.dart';
import 'package:curfox/screens/orders/statusOptions/intransit/receivedAtDestination.dart';
import 'package:curfox/screens/orders/statusOptions/pickup/confirmPickup.dart';
import 'package:curfox/screens/orders/statusOptions/pickup/dispatched.dart';
import 'package:curfox/screens/orders/statusOptions/pickup/pickedUp.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:page_transition/page_transition.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OrderDetail extends StatefulWidget {
  const OrderDetail({Key? key, required this.orderID}) : super(key: key);
  final String orderID;

  @override
  _OrderDetailState createState() => _OrderDetailState();
}

class _OrderDetailState extends State<OrderDetail> {
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      new GlobalKey<RefreshIndicatorState>();
  late Future<Order> orderFuture;
  late Future<dynamic> qrFuture;
  dynamic progress;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Widget buildButtons(String waybillNo, String key) {
    if (key == Constants.orderKeys['pickupPending']) {
      return ConfirmPickup(
          waybillNo: waybillNo, refresh: _refresh, progress: progress);
    } else if (key == Constants.orderKeys['pickedUp']) {
      return PickedUp(
          waybillNo: waybillNo, refresh: _refresh, progress: progress);
    } else if (key == Constants.orderKeys['dispatched']) {
      return Dispatched();
    } else if (key == Constants.orderKeys['deliveryPending']) {
      return DeliveryPending(
          waybillNo: waybillNo, refresh: _refresh, progress: progress);
    } else if (key == Constants.orderKeys['delivered'] ||
        key == Constants.orderKeys['delivered-pickup']) {
      return Delivered();
    } else if (key == Constants.orderKeys['partiallyDelivered']) {
      return PartialDelivery();
    } else if (key == Constants.orderKeys['returned']) {
      return Returned();
    } else if (key == Constants.orderKeys['dispatchedFromOrigin']) {
      return DispatchedFromOrigin(
          waybillNo: waybillNo, refresh: _refresh, progress: progress);
    } else if (key == Constants.orderKeys['receivedAtDestination']) {
      return ReceivedAtDestination();
    } else {
      return Container();
    }
  }

  Future<Null> _refresh() async {
    orderFuture = OrderService.fetchOrderByID(widget.orderID);
    qrFuture = OrderService.fetchQR(widget.orderID);
    setState(() {});
    return null;
  }

  Future<bool> _onBackPressed() async {
    Navigator.pushReplacement(
      context,
      PageTransition(
          type: PageTransitionType.topToBottom,
          duration: Duration(milliseconds: 250),
          curve: Curves.ease,
          child: OrderList()),
    );
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPressed,
      child: ProgressHUD(child: Builder(builder: (context) {
        progress = ProgressHUD.of(context);
        return FutureBuilder<Order>(
          future: orderFuture,
          builder: (BuildContext context, AsyncSnapshot<Order> snapshot) {
            if (snapshot.hasData) {
              String waybillNo = snapshot.data!.waybillNo;
              String key = snapshot.data!.status.key!;
              bool hasRemark = snapshot.data!.remarks!.isNotEmpty;
              bool isDeliveryPending = key == 'key_6' || key == 'key_12';

              return OrderDetailLayout(
                onBackPressed: _onBackPressed,
                imgFromTop: key == Constants.orderKeys['deliveryPending']
                    ? hasRemark
                        ? 530
                        : 500
                    : hasRemark
                        ? 460
                        : 420,
                child: Container(
                  height: key == Constants.orderKeys['deliveryPending']
                      ? hasRemark
                          ? 530
                          : 500
                      : hasRemark
                          ? 460
                          : 420,
                  child: RefreshIndicator(
                    key: _refreshIndicatorKey,
                    onRefresh: _refresh,
                    child: Center(
                      child:
                          NotificationListener<OverscrollIndicatorNotification>(
                        onNotification: (overscroll) {
                          overscroll.disallowIndicator();
                          return false;
                        },
                        child: ListView(
                          shrinkWrap: true,
                          children: [
                            CustomerInformation(order: snapshot.data),
                            hasRemark
                                ? Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Latest remark",
                                        style: TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.w600),
                                      ),
                                      Flexible(
                                        child: Text(
                                          snapshot
                                              .data!.remarks!.last['remark'],
                                          textAlign: TextAlign.right,
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500),
                                        ),
                                      )
                                    ],
                                  )
                                : Container(),
                            hasRemark
                                ? Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Spacer(),
                                          Text(
                                            (snapshot.data!.remarks!
                                                            .last['remarkBy']
                                                        ['first_name'] ??
                                                    '') +
                                                " " +
                                                (snapshot.data!.remarks!
                                                            .last['remarkBy']
                                                        ['last_name'] ??
                                                    ''),
                                            textAlign: TextAlign.right,
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                color: AppColors.primary),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 3),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Spacer(),
                                          Text(
                                            DateTime.parse(snapshot
                                                    .data!
                                                    .remarks!
                                                    .last['created_at'])
                                                .toLocal()
                                                .toString()
                                                .substring(0, 16),
                                            textAlign: TextAlign.right,
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black
                                                    .withOpacity(0.7)),
                                          ),
                                        ],
                                      ),
                                    ],
                                  )
                                : Container(),
                            Padding(
                              padding: EdgeInsets.fromLTRB(0, 10, 0, 10),
                              child: Row(
                                children: [
                                  // QR Payment Section using FutureBuilder
                                  FutureBuilder<dynamic>(
                                    future:
                                        qrFuture, // Use qrFuture for fetching the QR code
                                    builder: (context, snapshot) {
                                      if (snapshot.connectionState ==
                                          ConnectionState.waiting) {
                                        print('a');
                                        return CircularProgressIndicator(); // Loading spinner
                                      } else if (snapshot.hasError) {
                                        print('b');
                                        return Icon(Icons.error,
                                            color: Colors.red); // Error state
                                      } else if (!snapshot.hasData ||
                                          snapshot.data == null) {
                                        print('c');
                                        return Icon(Icons.qr_code,
                                            size: 30,
                                            color: Colors
                                                .black); // No QR available
                                      }
                                      return SizedBox(
                                        width: 0,
                                        height: 0,
                                      );
                                    },
                                  ),
                                  isDeliveryPending
                                      ? GestureDetector(
                                          onTap: () {
                                            showDialog(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return AlertDialog(
                                                  title: Text('QR Code'),
                                                  content:
                                                      FutureBuilder<dynamic>(
                                                    future:
                                                        qrFuture, // Use qrFuture for fetching the QR code
                                                    builder:
                                                        (context, snapshot) {
                                                      if (snapshot
                                                              .connectionState ==
                                                          ConnectionState
                                                              .waiting) {
                                                        return Center(
                                                            child:
                                                                CircularProgressIndicator()); // Loading spinner
                                                      } else if (snapshot
                                                          .hasError) {
                                                        return Icon(Icons.error,
                                                            color: Colors
                                                                .red); // Error state
                                                      } else if (!snapshot
                                                              .hasData ||
                                                          snapshot.data ==
                                                              null) {
                                                        return Icon(
                                                            Icons.qr_code,
                                                            size: 30,
                                                            color: Colors
                                                                .black); // No QR available
                                                      }
                                                      // Display the SVG QR code
                                                      return SvgPicture.memory(
                                                        base64Decode(
                                                            snapshot.data!),
                                                        width:
                                                            200, // Adjust the width and height as necessary
                                                        height: 200,
                                                        placeholderBuilder:
                                                            (context) =>
                                                                CircularProgressIndicator(),
                                                      );
                                                    },
                                                  ),
                                                  actions: <Widget>[
                                                    TextButton(
                                                      child: Text('Close'),
                                                      onPressed: () {
                                                        Navigator.of(context)
                                                            .pop(); // Close the dialog
                                                      },
                                                    ),
                                                  ],
                                                );
                                              },
                                            );
                                          },
                                          child: Icon(
                                            Icons.qr_code,
                                            size: 30,
                                            color: Colors
                                                .black, // You can change the color based on your logic
                                          ),
                                        )
                                      : Spacer(),
                                  Spacer(),
                                  GestureDetector(
                                    onTap: () async {
                                      String url =
                                          "tel://${snapshot.data!.customerPhone}";
                                      if (await canLaunchUrlString(url)) {
                                        await launchUrlString(url);
                                      } else {
                                        throw 'Could not launch a call to $url';
                                      }
                                    },
                                    child: Icon(
                                      Icons.call_rounded,
                                      color: snapshot
                                              .data!.customerPhone.isNotEmpty
                                          ? Color.fromARGB(255, 28, 85, 42)
                                          : Colors.black,
                                      size: 30,
                                    ),
                                  ),
                                  Spacer(),
                                  GestureDetector(
                                    onTap: () async {
                                      String customerName = snapshot
                                          .data!.customerName
                                          .replaceAll(RegExp(' '), '+');
                                      dynamic merchantName = snapshot
                                          .data!.merchant!.name
                                          .replaceAll(RegExp(' '), '+');
                                      dynamic riderName = snapshot
                                          .data!.rider!.name
                                          .replaceAll(RegExp(' '), '+');
                                      String companyName = StateHelpers
                                          .businessSettings.companyName
                                          .replaceAll(RegExp(' '), '+');
                                      String trackingNumber = snapshot
                                          .data!.waybillNo
                                          .replaceAll(RegExp(' '), '+');

                                      // String message = "Hi+,+$customerName%21%0A%0AThank+you+for+placing+your+order+with+$merchantName%2E+The+order+will+be+delivered+by+$riderName+from+$companyName%2C+your+order+tracking+number+is+$trackingNumber%2E+Please+be+kind+enough+to+share+your+delivery+location%2E";
                                      String message =
                                          "Hi+,+$customerName%21%0AYour+package+placed+with+$merchantName+will+be+delivered+by+me+from+$companyName%2E+Your+order+tracking+number+is+$trackingNumber%2E+Please+be+kind+enough+to+share+your+delivery+location%2E%0AThank+you%2E";

                                      String url =
                                          "https://api.whatsapp.com/send/?phone=${int.parse(snapshot.data!.customerPhone).toInt()}&text=$message&type=phone_number&app_absent=0";
                                      if (await canLaunch(
                                          Uri.decodeComponent(url))) {
                                        await launch(Uri.decodeComponent(url));
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(const SnackBar(
                                                content: Text(
                                                    "Whatsapp not installed")));
                                      }
                                    },
                                    child: FaIcon(
                                      FontAwesomeIcons.whatsapp,
                                      color: snapshot
                                              .data!.customerPhone.isNotEmpty
                                          ? Color.fromARGB(255, 29, 190, 96)
                                          : Colors.black,
                                      size: 30,
                                    ),
                                  ),
                                  Spacer(),
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                          context,
                                          new MaterialPageRoute(
                                              builder: (context) =>
                                                  OrderReviews(
                                                      orderID:
                                                          widget.orderID)));
                                    },
                                    child: Icon(
                                      Icons.chat,
                                      color: snapshot.data!.remarks!.isNotEmpty
                                          ? AppColors.primary
                                          : Colors.black,
                                      size: 30,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 5),
                            buildButtons(waybillNo, key),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            } else {
              return OrderDetailLayout(
                onBackPressed: _onBackPressed,
                child: Container(
                  height: 420,
                  child: LoadingIndicator(),
                ),
              );
            }
          },
        );
      })),
    );
  }
}

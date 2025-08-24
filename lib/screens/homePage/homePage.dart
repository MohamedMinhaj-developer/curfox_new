import 'dart:io' show Platform, exit;
import 'package:curfox/infrastructure/services/apiService.dart';
import 'package:flutter/services.dart';
import 'package:curfox/helpers/customIcons.dart';
import 'package:curfox/helpers/mixins.dart';
import 'package:curfox/helpers/stateHelpers.dart';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/infrastructure/models/app/menuItem.dart';
import 'package:curfox/infrastructure/services/financeService.dart';
import 'package:curfox/infrastructure/services/orderService.dart';
import 'package:curfox/screens/scanner/scanner.dart';
import 'package:curfox/screens/settings/settings.dart';
import 'package:curfox/screens/widgets/modalBottomSheet.dart';
import 'package:curfox/screens/orders/orderList.dart';
import 'package:curfox/screens/profile/profile.dart';
import 'package:curfox/screens/homePage/components/codDashboard.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:curfox/screens/homePage/components/pendingCard.dart';
import 'package:curfox/screens/homePage/components/pickedUpCards.dart';
import 'package:curfox/screens/homePage/components/totalEarning.dart';
import 'package:curfox/screens/widgets/noPermissionComponent.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _settingResourcePublic = '/settings';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scaffoldKey = new GlobalKey<ScaffoldState>();
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      new GlobalKey<RefreshIndicatorState>();
  late Future<dynamic> futureOrderSummary;
  late Future<dynamic> futureFinanceDashboard;

  late SharedPreferences prefs;

  @override
  void initState() {
    super.initState();
    _refresh();
    _fetchThemeSettingNoAuth();
  }

  Future<void> _fetchThemeSettingNoAuth() async {
    // get color from back end
    final response =
        await ApiService.get('$_settingResourcePublic/theme-color-mobile', 200);
    final color = response['rgbo_color'];
    final List<int> colorList = List<int>.from(color);

    // Initialize shared preferences
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Save the color value in shared preferences
    await prefs.setStringList(
        'app_color', colorList.map((c) => c.toString()).toList());

    // Apply the saved color value
    final savedColor = prefs.getStringList('app_color');
    if (savedColor != null) {
      AppColors.updatePrimaryColor(
          savedColor.map((c) => int.parse(c)).toList());
    }
    // Delay a short time to give shared preferences a chance to save
    await Future.delayed(Duration(milliseconds: 100));

    // Force a refresh of the home page to update the app bar color
    setState(() {});
  }

  Future<Null> _refresh() async {
    futureOrderSummary = OrderService.fetchOrderSummary();
    futureFinanceDashboard = FinanceService.fetchRiderFinanceDashboardDetails();
    setState(() {});
    return null;
  }

  void initializeHelperStates(String orderType, int index) {
    StateHelpers.selectedOrderType = orderType;
    StateHelpers.selectedTabIndex = index;
  }

  Future<bool> _onBackPressed() async {
    if (Platform.isAndroid) {
      SystemNavigator.pop();
    } else if (Platform.isIOS) {
      exit(0);
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPressed,
      child: Scaffold(
        key: _scaffoldKey,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Stack(
            children: [
              Positioned.fill(
                child: Align(
                  alignment: Alignment.center,
                  child: Text("HOME"),
                ),
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      _scaffoldKey.currentState!.openDrawer();
                    },
                    child: Icon(
                      Icons.account_circle_rounded,
                      size: 40,
                    ),
                  ),
                  Spacer(),
                  GestureDetector(
                      onTap: () {
                        showModalSheet(
                            context,
                            [
                              MenuItem(
                                icon: CustomIcons.barcode,
                                iconSize: 20,
                                itemName: "Barcode Submit",
                                color: AppColors.gray['darker'],
                                onTap: () async {
                                  Navigator.pushReplacement(
                                    context,
                                    PageTransition(
                                      type: PageTransitionType.rightToLeft,
                                      duration: Duration(milliseconds: 250),
                                      curve: Curves.ease,
                                      child:
                                          Scanner(scanType: "Barcode Submit"),
                                    ),
                                  );
                                },
                              ),
                              MenuItem(
                                icon: CustomIcons.QRCode,
                                iconSize: 26,
                                itemName: "QR Submit",
                                color: AppColors.gray['darker'],
                                onTap: () async {
                                  Navigator.pushReplacement(
                                    context,
                                    PageTransition(
                                      type: PageTransitionType.rightToLeft,
                                      duration: Duration(milliseconds: 250),
                                      curve: Curves.ease,
                                      child: Scanner(scanType: "QR Submit"),
                                    ),
                                  );
                                },
                              ),
                              MenuItem(
                                icon: Icons.app_settings_alt,
                                iconSize: 26,
                                itemName: "Settings",
                                color: AppColors.gray['darker'],
                                onTap: () async {
                                  Navigator.pushReplacement(
                                    context,
                                    PageTransition(
                                      type: PageTransitionType.rightToLeft,
                                      duration: Duration(milliseconds: 250),
                                      curve: Curves.ease,
                                      child: Settings(),
                                    ),
                                  );
                                },
                              ),
                            ],
                            260);
                      },
                      child: Icon(
                        CustomIcons.settings,
                        size: 40,
                      )),
                ],
              )
            ],
          ),
          backgroundColor: AppColors.primary,
          shape: ContinuousRectangleBorder(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(50.0),
              bottomRight: Radius.circular(50.0),
            ),
          ),
          toolbarHeight:
              MediaQuery.of(context).orientation == Orientation.portrait
                  ? 90
                  : 70,
        ),
        drawer: Profile(),
        body: RefreshIndicator(
          key: _refreshIndicatorKey,
          onRefresh: _refresh,
          color: AppColors.primary,
          child: FutureBuilder<dynamic>(
            future: futureOrderSummary,
            builder: (context, snapshot) {
              try {
                if (snapshot.data
                    .toString()
                    .contains("User does not have the right permissions"))
                  return NoPermissionComponent();
                if (snapshot.hasData) {
                  return Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.white,
                          AppColors.blue['bgGradient']!,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Center(
                      child: ListView(
                        shrinkWrap: true,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  initializeHelperStates('Pickup', 0);
                                  Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => OrderList()));
                                },
                                child: PendingCardWidget(
                                  title: "Pending Pickup",
                                  amount: snapshot.data['pickup_pending']
                                          ['count']
                                      .toString(),
                                  types: "ORDERS",
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  initializeHelperStates('Delivery', 0);
                                  Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => OrderList()));
                                },
                                child: PendingCardWidget(
                                    title: "Pending Delivery",
                                    amount: snapshot.data['delivery_pending']
                                            ['count']
                                        .toString(),
                                    types: "ORDERS"),
                              ),
                            ],
                          ),
                          StateHelpers.orderSettings.truckDriverEnabled &&
                                  StateHelpers
                                          .orderSettings.truckDriverRoleName ==
                                      'Rider'
                              ? Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        initializeHelperStates('In Transit', 0);
                                        Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    OrderList()));
                                      },
                                      child: Container(
                                        width:
                                            MediaQuery.of(context).size.width,
                                        child: Padding(
                                          padding: EdgeInsets.fromLTRB(
                                              15, 0, 15, 10),
                                          child: Container(
                                              padding: EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                color: AppColors.primary,
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "In Transit Orders",
                                                  style: TextStyle(
                                                      fontSize: 18,
                                                      color: Colors.white),
                                                ),
                                              )),
                                        ),
                                      ),
                                    )
                                  ],
                                )
                              : Container(),
                          FutureBuilder(
                              future: futureFinanceDashboard,
                              builder: (BuildContext context,
                                  AsyncSnapshot<dynamic> snapshot) {
                                if (snapshot.hasData) {
                                  return Column(
                                    children: [
                                      Align(
                                        child: Column(
                                          children: [
                                            TotalEarningCardWidget(
                                              title: "Total Earning",
                                              amount: numberWithCommas(snapshot
                                                      .data['total_earnings']
                                                  ['rider_commission']),
                                              currency: StateHelpers
                                                          .businessSettings
                                                          .companyCurrency ==
                                                      'Rs'
                                                  ? 'LKR'
                                                  : StateHelpers
                                                      .businessSettings
                                                      .companyCurrency,
                                              subTitle1:
                                                  "Total Commissions to be Paid",
                                              totalCommissionsToBePaid:
                                                  numberWithCommas(snapshot
                                                              .data[
                                                          'total_earnings_to_be_paid']
                                                      ['rider_commission']),
                                              subTitle2:
                                                  "Total Commission Recieved",
                                              totalCommissionPaid:
                                                  numberWithCommas(snapshot
                                                              .data[
                                                          'total_earnings_paid']
                                                      ['rider_commission']),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Align(
                                        child: CodDetailedDashboardWidget(
                                          depositTitle:
                                              "Total COD to be deposited",
                                          depositAmount: numberWithCommas(
                                              snapshot.data[
                                                      'total_cod_to_deposit']
                                                  ['deposit_amount']),
                                          handTitle: "Total COD in hand",
                                          handAmount: numberWithCommas(
                                              snapshot.data['total_cod_in_hand']
                                                  ['sum']),
                                          currency: StateHelpers
                                                      .businessSettings
                                                      .companyCurrency ==
                                                  'Rs'
                                              ? 'LKR'
                                              : StateHelpers.businessSettings
                                                  .companyCurrency,
                                        ),
                                      ),
                                    ],
                                  );
                                } else {
                                  return Container(
                                    height: MediaQuery.of(context).size.height *
                                        0.3,
                                    child: LoadingIndicator(),
                                  );
                                }
                              }),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  initializeHelperStates('Pickup', 1);
                                  Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => OrderList()));
                                },
                                child: PickedupCardWidget(
                                  title: "Total Picked Up",
                                  amount: snapshot.data['picked_up']['count']
                                      .toString(),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  initializeHelperStates('Delivery', 1);
                                  Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => OrderList()));
                                },
                                child: PickedupCardWidget(
                                  title: "Total Delivered",
                                  amount: snapshot.data['delivered']['count']
                                      .toString(),
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                } else {
                  return LoadingIndicator();
                }
              } catch (e) {
                print(e);
                return LoadingIndicator();
              }
            },
          ),
        ),
      ),
    );
  }
}

@override
Widget build(BuildContext context) {
  // TODO: implement build
  throw UnimplementedError();
}

void _refresh() {}

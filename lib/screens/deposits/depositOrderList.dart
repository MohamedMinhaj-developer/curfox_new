import 'dart:convert';
import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/infrastructure/models/data/order.dart';
import 'package:curfox/infrastructure/services/financeService.dart';
import 'package:curfox/screens/deposits/components/depositDetailModal.dart';
import 'package:curfox/screens/deposits/depositList.dart';
import 'package:curfox/screens/widgets/OrderRow.dart';
import 'package:curfox/screens/widgets/customAppbar.dart';
import 'package:curfox/screens/widgets/filters.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:curfox/screens/widgets/noDataComponent.dart';
import 'package:curfox/screens/widgets/paginationBar.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:page_transition/page_transition.dart';

class DepositOrderList extends StatefulWidget {
  const DepositOrderList({Key? key}) : super(key: key);

  @override
  _DepositOrderListState createState() => _DepositOrderListState();
}

class _DepositOrderListState extends State<DepositOrderList> {
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey = new GlobalKey<RefreshIndicatorState>();
  final _scaffoldKey = new GlobalKey<ScaffoldState>();

  List<String> selectedWaybills = [];

  int page = 1;
  bool _hasNextPage = true;
  int perPage = 10;
  dynamic progress;

  dynamic filters = {};
  String filterQuery = "";

  void setFilters(newFilters) {
    setState(() {
      filters = newFilters;
      filterQuery = "";
      newFilters.forEach((key, value) {
        if (value != null) {
          filterQuery += "filter[$key]=$value&";
        }
      });
    });
  }

  Future<dynamic> _refresh() async {
    setState(() {
      selectedWaybills.clear();
    });
    return false;
  }

  void setPageLimit(value) {
    perPage = int.parse(value);
    _refresh();
    Navigator.of(context).pop();
  }

  void setSelectedWaybills(value) {
    setState(() {
      selectedWaybills = value;
    });
  }

  Future<dynamic> _getOrders() async {
    try{
      String? cachedUserData = await CacheService.getUserData();
      dynamic userData = jsonDecode(cachedUserData!);
      return FinanceService.fetchRiderFinanceOrders(userData['id'], filterQuery, page: page, perPage: perPage);
    } catch(e){

    }
  }

  Future<bool> _onBackPressed() async {
    Navigator.pushReplacement(
      context,
      PageTransition(type: PageTransitionType.topToBottom, duration: Duration(milliseconds: 250), curve: Curves.ease, child: DepositList()),
    );
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPressed,
      child: Scaffold(
        key: _scaffoldKey,
        appBar: customAppbar(context, onBackPressed: _onBackPressed, title: "Generate Deposit", showHomeIcon: false, showFilters: true, scaffoldKey: _scaffoldKey),
        endDrawer: Filters(
          waybill: true,
          customerName: true,
          customerMobile: true,
          createdDate: true,
          filters: filters,
          setFilters: setFilters,
          createdDateFilterKey: 'orders.created_at',
        ),
        body: ProgressHUD(
          child: Builder(
            builder: (BuildContext context) {
              progress = ProgressHUD.of(context);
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
                child: RefreshIndicator(
                  key: _refreshIndicatorKey,
                  onRefresh: _refresh,
                  color: AppColors.primary,
                  child: FutureBuilder<dynamic>(
                    future: _getOrders(),
                    builder: (context, snapshot) {
                      if (snapshot.hasData && snapshot.data.runtimeType != String) {
                        List responseData = snapshot.data["data"];
                        List<Order> orders = responseData.map((data) => Order.fromJson(data)).toList();
                        if (orders.isNotEmpty) {
                          _hasNextPage = snapshot.data['meta']['current_page'] != snapshot.data['meta']['last_page'];
                          return NotificationListener<OverscrollIndicatorNotification>(
                            onNotification: (overscroll) {
                              overscroll.disallowIndicator();
                              return false;
                            },
                            child: Column(
                              children: [
                                Expanded(
                                  child: ListView.builder(
                                    itemCount: orders.length + 1,
                                    itemBuilder: (BuildContext context, int index) {
                                      if (index == 0) {
                                        return Column(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              children: [
                                                Container(
                                                  margin: EdgeInsets.fromLTRB(0, 10, 10, 10),
                                                  child: RoundedButton(
                                                    text: "Generate",
                                                    buttonColor: selectedWaybills.length > 0 ? AppColors.primary : AppColors.gray['dark']!,
                                                    horizontalPadding: 20,
                                                    paddingTop: 10,
                                                    borderRadius: 5,
                                                    onPressed: () async {
                                                      if (selectedWaybills.isNotEmpty) {
                                                        return showDialog(
                                                          context: context,
                                                          builder: (BuildContext context) {
                                                            return DepositDetailModal(selectedWaybills: selectedWaybills);
                                                          },
                                                        );
                                                      }
                                                    },
                                                  ),
                                                ),
                                                Container(
                                                  width: 118,
                                                  margin: EdgeInsets.fromLTRB(0, 10, 20, 10),
                                                  child: RoundedButton(
                                                    text: selectedWaybills.length == 0 ? "Select all" : "Deselect all",
                                                    buttonColor: selectedWaybills.length == 0 ? AppColors.primary : AppColors.red['light']!,
                                                    horizontalPadding: 20,
                                                    paddingTop: 10,
                                                    borderRadius: 5,
                                                    onPressed: () {
                                                      setState(() {
                                                        if (selectedWaybills.length == 0) {
                                                          for (dynamic order in snapshot.data["data"]!) {
                                                            selectedWaybills.add(order['waybill_number']);
                                                          }
                                                        } else {
                                                          selectedWaybills.clear();
                                                        }
                                                      });
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        );
                                      } else {
                                        return OrderRow(
                                          key: Key(orders[index - 1].waybillNo),
                                          order: orders[index - 1],
                                          submitSelected: true,
                                          selectedWaybills: selectedWaybills,
                                          setSelectedWaybills: setSelectedWaybills,
                                        );
                                      }
                                    },
                                  ),
                                ),
                                PaginationBar(
                                    meta: snapshot.data['meta'],
                                    hasNextPage: _hasNextPage,
                                    currentPage: page,
                                    onLeftTap: () {
                                      page--;
                                    },
                                    onRightTap: () {
                                      page++;
                                    },
                                    refreshFunction: () async {
                                      progress.show();
                                      await _getOrders();
                                      progress.dismiss();
                                      setState(() {});
                                    },
                                    perPage: perPage,
                                    setPageLimit: setPageLimit),
                              ],
                            ),
                          );
                        } else {
                          return NoDataComponent(
                            animationFile: 'emptyBox',
                            text: 'You have no orders for which deposits can be created',
                          );
                        }
                      } else {
                        return Padding(
                          padding: const EdgeInsets.fromLTRB(0, 0, 0, 40),
                          child: LoadingIndicator(),
                        );
                      }
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

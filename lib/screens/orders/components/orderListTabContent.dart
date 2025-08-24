import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/helpers/stateHelpers.dart';
import 'package:curfox/infrastructure/models/data/order.dart';
import 'package:curfox/infrastructure/services/orderService.dart';
import 'package:curfox/screens/widgets/OrderRow.dart';
import 'package:curfox/screens/widgets/noDataComponent.dart';
import 'package:curfox/screens/orders/components/orderUpdateDialog.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:curfox/screens/widgets/paginationBar.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class OrderListTabContent extends StatefulWidget {
  const OrderListTabContent({Key? key, required this.orderStatusKey, this.allOrders = false, required this.showDetailedInfo, required this.filterQuery}) : super(key: key);
  final String orderStatusKey;
  final bool allOrders;
  final bool showDetailedInfo;
  final String filterQuery;

  @override
  _OrderListTabContentState createState() => _OrderListTabContentState();
}

class _OrderListTabContentState extends State<OrderListTabContent> {
  late ScrollController _controller;
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey = new GlobalKey<RefreshIndicatorState>();
  final List<String> noFurtherUpdates = [
    Constants.orderKeys['dispatched']!,
    Constants.orderKeys['receivedAtDestination']!,
    Constants.orderKeys['delivered']!,
    Constants.orderKeys['partiallyDelivered']!,
    Constants.orderKeys['delivered-pickup']!,
    Constants.orderKeys['returned']!,
    "All",
  ];
  bool submitSelected = false;
  List<String> selectedWaybills = [];

  int page = 1;
  bool _hasNextPage = true;
  int perPage = 10;
  dynamic progress;

  @override
  void initState() {
    _controller = new ScrollController();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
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

  Future<dynamic> _refresh() async {
    setState(() {
      selectedWaybills.clear();
    });
    return false;
  }

  Future<dynamic> _getOrders() async {
    return await OrderService.fetchOrders('filter[status]=${widget.orderStatusKey}&${widget.filterQuery}',
        page: page, perPage: perPage, riderOrderSortEnabled: Map.from(StateHelpers.appSettings)['rider_order_sort']);
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      key: _refreshIndicatorKey,
      onRefresh: _refresh,
      color: AppColors.primary,
      child: ProgressHUD(
        child: Builder(builder: (context) {
          progress = ProgressHUD.of(context);
          return FutureBuilder<dynamic>(
            future: _getOrders(),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                if (snapshot.data.runtimeType != String) {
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
                            child: Theme(
                              data: ThemeData(
                                canvasColor: Colors.transparent,
                                shadowColor: Colors.black.withOpacity(0.2),
                              ),
                              child: ReorderableListView.builder(
                                onReorder: (oldIndex, newIndex) async {
                                  if (Map.from(StateHelpers.appSettings)['rider_order_sort'] == true) {
                                    oldIndex -= 1;
                                    newIndex -= 1;
                                    if (oldIndex != -1 && newIndex != -1) {
                                      Order order = orders[oldIndex];
                                      if (newIndex > oldIndex) newIndex -= 1;
                                      OrderService.updateRiderSortIndex(int.parse(order.id), order.riderSortIndex, orders[newIndex].riderSortIndex);
                                      orders.removeAt(oldIndex);
                                      orders.insert(newIndex, order);
                                    }
                                  }
                                },
                                scrollController: _controller,
                                itemCount: orders.length + 1,
                                itemBuilder: (BuildContext context, int index) {
                                  if (index == 0) {
                                    return !widget.allOrders && !noFurtherUpdates.contains(widget.orderStatusKey.contains(',') ? widget.orderStatusKey.split(',')[1] : widget.orderStatusKey)
                                        ? Row(
                                            key: Key('button_row'),
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              submitSelected
                                                  ? Container(
                                                      margin: EdgeInsets.fromLTRB(0, 0, 20, 10),
                                                      child: RoundedButton(
                                                        text: "Update",
                                                        buttonColor: AppColors.primary,
                                                        horizontalPadding: !submitSelected ? 30 : 40,
                                                        paddingTop: 10,
                                                        borderRadius: 10,
                                                        onPressed: () async {
                                                          if (selectedWaybills.isNotEmpty) {
                                                            return showDialog(
                                                                context: context,
                                                                builder: (BuildContext context) {
                                                                  return OrderUpdateDialog(orderStatusKey: widget.orderStatusKey, selectedWaybills: selectedWaybills, refresh: _refresh);
                                                                });
                                                          } else {
                                                            await showCoolAlert(context, false, "No waybills selected");
                                                          }
                                                        },
                                                      ),
                                                    )
                                                  : Container(),
                                              Container(
                                                margin: EdgeInsets.fromLTRB(0, 0, 20, 10),
                                                child: RoundedButton(
                                                  text: !submitSelected ? "Select all" : "Cancel",
                                                  buttonColor: !submitSelected ? AppColors.primary : AppColors.red['light']!,
                                                  horizontalPadding: !submitSelected ? 30 : 37,
                                                  paddingTop: 10,
                                                  borderRadius: 10,
                                                  onPressed: () {
                                                    setState(() {
                                                      selectedWaybills.clear();
                                                      if (!submitSelected) {
                                                        for (dynamic order in snapshot.data["data"]!) {
                                                          selectedWaybills.add(order['waybill_number']);
                                                        }
                                                      }
                                                      submitSelected = !submitSelected;
                                                    });
                                                  },
                                                ),
                                              ),
                                            ],
                                          )
                                        : Container(key: Key('button_row'));
                                  } else {
                                    return OrderRow(
                                      key: Key(orders[index - 1].waybillNo),
                                      order: orders[index - 1],
                                      showDetailedInfo: widget.showDetailedInfo,
                                      submitSelected: submitSelected,
                                      selectedWaybills: selectedWaybills,
                                      setSelectedWaybills: setSelectedWaybills,
                                    );
                                  }
                                },
                              ),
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
                        orderStatusKey: widget.allOrders ? 'All' : (widget.orderStatusKey.contains(',') ? widget.orderStatusKey.split(',')[1] : widget.orderStatusKey), animationFile: 'emptyBox');
                  }
                } else {
                  return NoDataComponent(
                      orderStatusKey: widget.allOrders ? 'All' : (widget.orderStatusKey.contains(',') ? widget.orderStatusKey.split(',')[1] : widget.orderStatusKey), animationFile: 'emptyBox');
                }
              } else {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 0, 40),
                  child: LoadingIndicator(),
                );
              }
            },
          );
        }),
      ),
    );
  }
}

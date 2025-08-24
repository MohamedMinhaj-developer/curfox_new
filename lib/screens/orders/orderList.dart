import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/helpers/stateHelpers.dart';
import 'package:curfox/screens/homePage/homePage.dart';
import 'package:curfox/screens/widgets/customAppbar.dart';
import 'package:curfox/screens/orders/components/orderListTabContent.dart';
import 'package:curfox/screens/widgets/filters.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

class OrderList extends StatefulWidget {
  const OrderList({Key? key}) : super(key: key);

  @override
  _OrderListState createState() => _OrderListState();
}

class _OrderListState extends State<OrderList> with TickerProviderStateMixin {
  final _scaffoldKey = new GlobalKey<ScaffoldState>();
  static List<dynamic> tabs = [];
  late TabController _tabController;
  late ScrollController _scrollController;
  bool showDetailedInfo = false;

  dynamic filters ={};
  String filterQuery = "";

  void setFilters(newFilters){
    setState(() {
      filters = newFilters;
      filterQuery = "";
      newFilters.forEach((key,value) {
        if(value!=null){
          filterQuery+="filter[$key]=$value&";
        }
      });
    });
  }

  @override
  void initState() {
    super.initState();
    initializeTabs();
    _tabController = TabController(vsync: this, initialIndex: StateHelpers.selectedTabIndex, length: tabs.length);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        StateHelpers.selectedTabIndex = _tabController.index;
      }
    });
    _scrollController = ScrollController();
    _scrollController.addListener(() {
      double currentScrollPosition = _scrollController.position.pixels;
      if (currentScrollPosition > 30) {
        _scrollController.jumpTo(30);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void initializeTabs() {
    if (StateHelpers.selectedOrderType == 'Pickup') {
      tabs = [
        {'name': 'PENDING', 'key': Constants.orderKeys['pickupPending']},
        {'name': 'PICKED UP', 'key': Constants.orderKeys['pickedUp']},
        {'name': 'DISPATCHED', 'key': Constants.orderKeys['dispatched']},
        {'name': 'ALL', 'key': '${Constants.orderKeys['pickupPending']},${Constants.orderKeys['pickedUp']},${Constants.orderKeys['dispatched']}'},
      ];
    } else if(StateHelpers.selectedOrderType == 'Delivery') {
      tabs = [
        {'name': 'PENDING', 'key': Constants.orderKeys['deliveryPending']},
        {'name': 'DELIVERED', 'key': '${Constants.orderKeys['delivered-pickup']},${Constants.orderKeys['delivered']},${Constants.orderKeys['partiallyDelivered']}'},
        {'name': 'RETURNED', 'key': Constants.orderKeys['returned']},
        {
          'name': 'ALL',
          'key':
              '${Constants.orderKeys['deliveryPending']},${Constants.orderKeys['delivered-pickup']},${Constants.orderKeys['delivered']},${Constants.orderKeys['partiallyDelivered']},${Constants.orderKeys['returned']}'
        },
      ];
    } else {
      tabs = [
        {'name': 'DISPATCH-F-O', 'key': Constants.orderKeys['dispatchedFromOrigin']},
        {'name': 'RECEIVED-D', 'key': Constants.orderKeys['receivedAtDestination']},
      ];
    }
  }

  Future<bool> _onBackPressed() async {
    Navigator.pushReplacement(
      context,
      PageTransition(type: PageTransitionType.topToBottom, duration: Duration(milliseconds: 250), curve: Curves.ease, child: HomePage()),
    );
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPressed,
      child: Scaffold(
        key: _scaffoldKey,
        appBar: customAppbar(context, onBackPressed: _onBackPressed, showHomeIcon: false, showFilters: true, scaffoldKey: _scaffoldKey),
        endDrawer: Filters(waybill: true, customerName: true, customerMobile: true, createdDate: true, filters: filters, setFilters: setFilters, createdDateFilterKey: 'orders.created_at'),
        body: Builder(
          builder: (BuildContext context) {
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
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    Container(
                      height: 110,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(0, 0, 10, 5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  "Show Detailed Info",
                                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.center,
                                ),
                                Switch(
                                  onChanged: (value) {
                                    setState(() {
                                      showDetailedInfo = value;
                                    });
                                  },
                                  value: showDetailedInfo,
                                  activeColor: AppColors.primary,
                                  activeTrackColor: AppColors.primary.withOpacity(0.7),
                                  inactiveThumbColor: AppColors.gray['darker']!.withOpacity(0.8),
                                  inactiveTrackColor: AppColors.gray['dark']!.withOpacity(0.7),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            height: 40,
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  blurRadius: 12,
                                  offset: Offset(0, 2),
                                ),
                              ],
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(0),
                            ),
                            child: TabBar(
                                controller: _tabController,
                                isScrollable: true,
                                unselectedLabelColor: Colors.black,
                                indicator: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3),
                                  color: AppColors.primary,
                                ),
                                indicatorPadding: EdgeInsets.zero,
                                labelPadding: EdgeInsets.zero,
                                tabs: tabs
                                    .map(
                                      (tab) => Tab(
                                        child: Container(
                                          width: MediaQuery.of(context).size.width * ( StateHelpers.selectedOrderType == 'In Transit' ? 0.5: 0.25 ),
                                          child: Text(
                                            tab['name'],
                                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList()),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: MediaQuery.of(context).orientation == Orientation.portrait
                          ? (MediaQuery.of(context).size.height - 110 - Scaffold.of(context).appBarMaxHeight!.toDouble())
                          : MediaQuery.of(context).size.height,
                      child: TabBarView(
                        controller: _tabController,
                        children: tabs
                            .map((tab) => OrderListTabContent(
                                  orderStatusKey: tab['key'],
                                  allOrders: tab['name'] == 'ALL',
                                  showDetailedInfo: showDetailedInfo,
                                  filterQuery: filterQuery,
                                ))
                            .toList(),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

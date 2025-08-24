import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/helpers/stateHelpers.dart';
import 'package:curfox/infrastructure/models/data/deposit.dart';
import 'package:curfox/infrastructure/services/financeService.dart';
import 'package:curfox/screens/deposits/components/generateDepositButton.dart';
import 'package:curfox/screens/deposits/components/makePaymentModal.dart';
import 'package:curfox/screens/homePage/homePage.dart';
import 'package:curfox/screens/widgets/customAppbar.dart';
import 'package:curfox/screens/widgets/filters.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:curfox/screens/widgets/noDataComponent.dart';
import 'package:curfox/screens/widgets/paginationBar.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:page_transition/page_transition.dart';

class DepositList extends StatefulWidget {
  const DepositList({Key? key}) : super(key: key);

  @override
  _DepositListState createState() => _DepositListState();
}

class _DepositListState extends State<DepositList> {
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey = new GlobalKey<RefreshIndicatorState>();
  final _scaffoldKey = new GlobalKey<ScaffoldState>();

  List<String> selectedDeposits = [];

  int page = 1;
  bool _hasNextPage = true;
  int perPage = 10;
  dynamic progress;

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

  void setPageLimit(value){
    perPage = int.parse(value);
    _refresh();
    Navigator.of(context).pop();
  }

  Future<dynamic> _refresh() async {
    setState(() {
      selectedDeposits.clear();
    });
    return false;
  }

  Future<dynamic> _getDeposits() async {
    return FinanceService.fetchDeposits(filterQuery, page: page, perPage: perPage);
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
        appBar: customAppbar(context, onBackPressed: _onBackPressed, title: "Finance", showHomeIcon: false, showFilters: true, scaffoldKey: _scaffoldKey),
        endDrawer: Filters(refNo: true, financeStatus: true, createdDate:true, filters: filters, setFilters: setFilters),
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
                    future: _getDeposits(),
                    builder: (context, snapshot) {
                      if (snapshot.hasData  && snapshot.data.runtimeType != String) {
                        List responseData = snapshot.data["data"];
                        List<Deposit> deposits = responseData.map((data) => Deposit.fromJson(data  as Map<String, dynamic>)).toList();
                        if (deposits.isNotEmpty) {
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
                                    itemCount: deposits.length + 1,
                                    itemBuilder: (BuildContext context, int index) {
                                      if (index == 0) {
                                        return Column(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.fromLTRB(0,0,20,0),
                                              child: GenerateDepositButton(),
                                            ),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              children: [
                                                Container(
                                                  margin: EdgeInsets.fromLTRB(0, 0, 10, 10),
                                                  child: RoundedButton(
                                                    text: "Make Payment",
                                                    buttonColor: selectedDeposits.length > 0 ? AppColors.primary : AppColors.gray['dark']!,
                                                    horizontalPadding: 20,
                                                    paddingTop: 10,
                                                    borderRadius: 5,
                                                    onPressed: () async {
                                                      if (selectedDeposits.isNotEmpty) {
                                                        return showDialog(
                                                            context: context,
                                                            builder: (BuildContext context) {
                                                              return MakePaymentModal(selectedDeposits: selectedDeposits, refresh: _refresh);
                                                            });
                                                      }
                                                    },
                                                  ),
                                                ),
                                                Container(
                                                  width: 118,
                                                  margin: EdgeInsets.fromLTRB(0, 0, 20, 10),
                                                  child: RoundedButton(
                                                    text: selectedDeposits.length == 0 ? "Select all" : "Deselect all",
                                                    buttonColor: selectedDeposits.length == 0 ? AppColors.primary : AppColors.red['light']!,
                                                    horizontalPadding: 20,
                                                    paddingTop: 10,
                                                    borderRadius: 5,
                                                    onPressed: () {
                                                      setState(() {
                                                        if (selectedDeposits.length == 0) {
                                                          for (dynamic deposit in snapshot.data["data"]!) {
                                                            selectedDeposits.add(deposit['id'].toString());
                                                          }
                                                        } else {
                                                          selectedDeposits.clear();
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
                                        String key = deposits[index - 1].status.key!;
                                        dynamic status = Constants.financeStatusMap[key]!['name'];
                                        dynamic statusColor = Constants.financeStatusMap[key]!['color'];
                                        String id = deposits[index - 1].id.toString();
                                        return Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            AnimatedContainer(
                                              duration: Duration(milliseconds: 200),
                                              width: 60,
                                              child: Center(
                                                child: GestureDetector(
                                                  onTap: () {
                                                    setState(() {
                                                      if (selectedDeposits.contains(id)) {
                                                        selectedDeposits.remove(id);
                                                      } else {
                                                        selectedDeposits.add(id);
                                                      }
                                                    });
                                                  },
                                                  child: AnimatedContainer(
                                                      width: 35,
                                                      height: 35,
                                                      duration: Duration(milliseconds: 200),
                                                      decoration: BoxDecoration(
                                                        color: selectedDeposits.contains(id) ? AppColors.primary : Colors.white,
                                                        borderRadius: BorderRadius.circular(5),
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color: Colors.grey.withOpacity(0.3),
                                                            blurRadius: 8,
                                                            offset: Offset(1, 1),
                                                          ),
                                                        ],
                                                      ),
                                                      child: Icon(
                                                        Icons.check,
                                                        color: selectedDeposits.contains(id) ? Colors.white : Colors.black,
                                                      )),
                                                ),
                                              ),
                                            ),
                                            AnimatedContainer(
                                              duration: Duration(milliseconds: 200),
                                              width: MediaQuery.of(context).size.width - 60,
                                              child: Container(
                                                margin: EdgeInsets.only(left: 20, top: 10, right: 20, bottom: 10),
                                                width: double.infinity,
                                                height: 50,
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
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          mainAxisAlignment: MainAxisAlignment.center,
                                                          children: [
                                                            Text(
                                                              deposits[index - 1].refNo,
                                                              style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
                                                            ),
                                                            Text(
                                                              "${StateHelpers.businessSettings.companyCurrency} ${deposits[index - 1].depositAmount.toString()}",
                                                              style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600, fontSize: 13),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      flex: 2,
                                                      child: Stack(
                                                        children: [
                                                          Container(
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
                                                                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                                                              ),
                                                            ),
                                                          ),
                                                          deposits[index - 1].isReversed
                                                              ? Positioned(
                                                                  top: 0,
                                                                  bottom: 0,
                                                                  left: 0,
                                                                  child: Container(
                                                                    height: double.infinity,
                                                                    width: 5,
                                                                    color: AppColors.red['light']!,
                                                                  ),
                                                                )
                                                              : Container(),
                                                        ],
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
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
                                      await _getDeposits();
                                      progress.dismiss();
                                      setState(() {});
                                    }, perPage:perPage, setPageLimit: setPageLimit),
                              ],
                            ),
                          );
                        } else {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              NoDataComponent(
                                animationFile: 'money',
                                text: 'You have no deposits created',
                              ),
                              GenerateDepositButton(),
                            ],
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

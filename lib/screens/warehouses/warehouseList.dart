import 'package:curfox/helpers/colors.dart';
import 'package:curfox/infrastructure/services/resourceService.dart';
import 'package:curfox/screens/widgets/customAppbar.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:flutter/material.dart';

import 'components/WarehouseImageComponent.dart';

class WarehouseList extends StatefulWidget {
  const WarehouseList({Key? key}) : super(key: key);

  @override
  _WarehouseListState createState() => _WarehouseListState();
}

class _WarehouseListState extends State<WarehouseList> {
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey = new GlobalKey<RefreshIndicatorState>();

  Future<dynamic> _refresh() async {
    setState(() {});
    return false;
  }

  Future<dynamic> _getWarehouses() async {
    return ResourceService.fetchAssignedWarehouses('noPagination');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(context, title: 'Assigned Warehouses', showHomeIcon:false, onBackPressed: () => Navigator.of(context).pop()),
      body: RefreshIndicator(
        key: _refreshIndicatorKey,
        onRefresh: _refresh,
        color: AppColors.primary,
        child: FutureBuilder<dynamic>(
          future: _getWarehouses(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              if (snapshot.data!.isNotEmpty) {
                return NotificationListener<OverscrollIndicatorNotification>(
                  onNotification: (overscroll) {
                    overscroll.disallowIndicator();
                    return false;
                  },
                  child: ListView.builder(
                      itemCount: snapshot.data!.length + 1,
                      itemBuilder: (BuildContext context, int index) {
                        if (index == 0 ) {
                          return WarehouseImageComponent();
                        } else {
                          return Container(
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
                                    child: Text(
                                      snapshot.data![index-1].refNo,
                                      style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 17),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Padding(
                                    padding: const EdgeInsets.fromLTRB(0, 0, 20, 0),
                                    child: Text(
                                      snapshot.data![index-1].name,
                                      textAlign: TextAlign.right,
                                      style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600, fontSize: 16),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          );
                        }
                      }),
                );
              } else {
                return Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        WarehouseImageComponent(screenWidth : 0.6),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                          child: Text(
                            "You have no assigned warehouses",
                            textAlign: TextAlign.right,
                            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600, fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
            } else {
              return LoadingIndicator();
            }
          },
        ),
      ),
    );
  }
}

import 'package:curfox/helpers/colors.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'customDropdown.dart';

class PaginationBar extends StatelessWidget {
  const PaginationBar({Key? key, required this.meta, required this.hasNextPage, required this.currentPage, required this.onLeftTap, required this.onRightTap, this.refreshFunction, required this.perPage, required this.setPageLimit }) : super(key: key);
  final dynamic meta;
  final bool hasNextPage;
  final int currentPage;
  final dynamic onLeftTap;
  final dynamic onRightTap;
  final dynamic refreshFunction;
  final int perPage;
  final dynamic setPageLimit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(0, 15, 0, 15),
      decoration: BoxDecoration(color: AppColors.primary, boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.7), spreadRadius: 0, blurRadius: 6, offset: Offset(-0, -1))]),
      child: Row(
        children: [
          SizedBox(width: 20),
          GestureDetector(
            onTap: () async {
              return showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
                      contentPadding: EdgeInsets.zero,
                      content: Container(
                        height: MediaQuery.of(context).orientation == Orientation.portrait ? 200 : MediaQuery.of(context).size.height,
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
                                Text(
                                  'Set Page Limit',
                                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: AppColors.primary),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 20),
                                CustomDropdown(
                                  selectedValue: perPage.toString(),
                                  itemList: [10,20,50,100,150].map<DropdownMenuItem<String>>((int value) {
                                    return DropdownMenuItem<String>(
                                      value: value.toString(),
                                      child: Text(
                                        value.toString(),
                                        style: TextStyle(color: Colors.black, fontSize: 16),
                                      ),
                                    );
                                  }).toList(),
                                  hint: "Set Page Limit",
                                  onChanged: setPageLimit,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  });
            },
            child: Text(
              '${meta['from']} to ${meta['to']} of ${meta['total']} entries',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          Spacer(),
          Transform.rotate(
            angle: -math.pi,
            child: Opacity(
              opacity: currentPage != 1 ? 1 : 0.6,
              child: GestureDetector(
                onTap: () {
                  if (currentPage != 1) {
                    onLeftTap();
                    refreshFunction();
                  }
                },
                child: Container(
                  width: 30,
                  height: 30,
                  child: Icon(
                    Icons.double_arrow,
                    size: 20,
                  ),
                  decoration: BoxDecoration(shape: BoxShape.circle, color: Color(0xFFe0f2f1)),
                ),
              ),
            ),
          ),
          SizedBox(width: 10),
          Opacity(
            opacity: !hasNextPage ? 0.6 : 1,
            child: GestureDetector(
              onTap: () {
                if (hasNextPage) {
                  onRightTap();
                  refreshFunction();
                }
              },
              child: Container(
                width: 30,
                height: 30,
                child: Icon(
                  Icons.double_arrow,
                  size: 20,
                ),
                decoration: BoxDecoration(shape: BoxShape.circle, color: Color(0xFFe0f2f1)),
              ),
            ),
          ),
          SizedBox(width: 20),
        ],
      ),
    );
  }
}

import 'package:curfox/helpers/colors.dart';
import 'package:curfox/infrastructure/models/app/menuItem.dart';
import 'package:flutter/material.dart';

showModalSheet(BuildContext context, List<MenuItem> menuItems, double height) {
  showModalBottomSheet(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topRight: Radius.circular(20),
        topLeft: Radius.circular(20),
      ),
    ),
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return Container(
            height: height,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(20),
                topLeft: Radius.circular(20),
              ),
              gradient: new LinearGradient(
                colors: [
                  AppColors.blue['bgGradient']!,
                  AppColors.blue['bgGradient']!,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 20,
                ),
                Center(
                  child: Container(
                    height: 4,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset: Offset(0, 0),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                ListView.builder(
                  itemCount: menuItems.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 5,
                      ),
                      child: GestureDetector(
                        onTap: () => menuItems[index].onTap(),
                        child: ListTile(
                          leading: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: menuItems[index].color,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.white10,
                                  spreadRadius: 3,
                                  blurRadius: 2,
                                  offset: Offset(0, 0),
                                ),
                              ],
                            ),
                            height: 45,
                            width: 45,
                            child: Icon(
                              menuItems[index].icon,
                              size: menuItems[index].iconSize,
                              color: Colors.white,
                            ),
                          ),
                          title: Text(
                            menuItems[index].itemName,
                            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 10),
              ],
            ),
          );
        },
      );
    },
  );
}

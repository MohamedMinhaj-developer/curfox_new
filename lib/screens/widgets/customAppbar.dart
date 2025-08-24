import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/stateHelpers.dart';
import 'package:curfox/screens/homePage/homePage.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

AppBar customAppbar(BuildContext context, {String title = "", bool showHomeIcon = true, required Function onBackPressed, bool showFilters = false, dynamic scaffoldKey}) {
  return AppBar(
    automaticallyImplyLeading: false,
    backgroundColor: AppColors.primary,
    actions: [Container()],
    shape: ContinuousRectangleBorder(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(60.0),
        bottomRight: Radius.circular(60.0),
      ),
    ),
    toolbarHeight: MediaQuery.of(context).orientation == Orientation.portrait ? 90 : 70,
    title: Stack(
      children: [
        Positioned.fill(
          child: Align(
            alignment: Alignment.center,
            child: Text(title != "" ? title : "${StateHelpers.selectedOrderType.split(" ")[0].toUpperCase()}"),
          ),
        ),
        Row(
          children: [
            GestureDetector(
              onTap: () {
                onBackPressed();
              },
              child: Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: 30,
              ),
            ),
            Spacer(),
            showFilters
                ? GestureDetector(
                    onTap: () {
                      if (scaffoldKey != null) {
                        scaffoldKey.currentState!.openEndDrawer();
                      }
                    },
                    child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Container(
                          height: 28,
                          width: 28,
                          child: Image.asset("assets/images/filter.png", fit: BoxFit.fill),
                        )),
                  )
                : Container(),
            showHomeIcon
                ? Padding(
                    padding: EdgeInsets.only(right: 5.0),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          PageTransition(type: PageTransitionType.topToBottom, duration: Duration(milliseconds: 250), curve: Curves.ease, child: HomePage()),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(18.0),
                        child: Icon(
                          Icons.home,
                          size: 35,
                        ),
                      ),
                    ),
                  )
                : Container(),
          ],
        )
      ],
    ),
  );
}

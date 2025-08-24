import 'package:curfox/helpers/colors.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../widgets/customAppbar.dart';

class OrderDetailLayout extends StatefulWidget {
  const OrderDetailLayout({Key? key, required this.child, this.imgFromTop = 360, this.appBarTitle = "", required this.onBackPressed}) : super(key: key);
  final Widget child;
  final String appBarTitle;
  final double imgFromTop;
  final Function onBackPressed;

  @override
  _OrderDetailLayoutState createState() => _OrderDetailLayoutState();
}

class _OrderDetailLayoutState extends State<OrderDetailLayout> {
  Widget buildImage(double displacementTop) {
    return Container(
      margin: EdgeInsets.fromLTRB(0, displacementTop, 40, 40),
      width: MediaQuery.of(context).orientation == Orientation.portrait ? MediaQuery.of(context).size.width * 0.9 : MediaQuery.of(context).size.width * 0.4,
      height: MediaQuery.of(context).orientation == Orientation.portrait ? MediaQuery.of(context).size.width * 0.9 : MediaQuery.of(context).size.width * 0.4,
      child: Lottie.asset(
        'assets/animations/rider.json',
      ),
    );
  }

  Widget buildLayoutContainer() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.fromLTRB(20, 20, 20, 0),
      padding: EdgeInsets.all(30),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white,
            AppColors.blue['bgGradientLight']!,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.all(Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 12,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: widget.child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
        context,
        title: widget.appBarTitle,
        onBackPressed: widget.onBackPressed
      ),
      body: Builder(
        builder: (context) {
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
            child: ListView(
              children: [
                MediaQuery.of(context).orientation == Orientation.portrait
                    ? Stack(
                        clipBehavior: Clip.none,
                        children: [
                          buildImage(widget.imgFromTop),
                          buildLayoutContainer(),
                        ],
                      )
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
                            child: buildImage(0),
                          ),
                          Container(
                            width: MediaQuery.of(context).size.width * 0.5,
                            margin: EdgeInsets.fromLTRB(0, 0, 30, 30),
                            child: buildLayoutContainer(),
                          ),
                        ],
                      ),
              ],
            ),
          );
        },
      ),
    );
  }
}

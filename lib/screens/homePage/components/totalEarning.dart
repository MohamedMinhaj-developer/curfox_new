import 'package:avatar_glow/avatar_glow.dart';
import 'package:curfox/helpers/colors.dart';
import 'package:flutter/material.dart';

class TotalEarningCardWidget extends StatefulWidget {
  final String title;
  final String amount;
  final String currency;
  final String subTitle1;
  final String subTitle2;
  final String totalCommissionsToBePaid;
  final String totalCommissionPaid;

  const TotalEarningCardWidget(
      {required this.title,
      required this.amount,
      required this.currency,
      required this.subTitle1,
      required this.totalCommissionsToBePaid,
      required this.subTitle2,
      required this.totalCommissionPaid});

  @override
  _TotalEarningCardWidgetState createState() => _TotalEarningCardWidgetState();
}

class _TotalEarningCardWidgetState extends State<TotalEarningCardWidget>
    with TickerProviderStateMixin {
  late AnimationController _borderAnimationController;

  @override
  void initState() {
    super.initState();
    _borderAnimationController = new AnimationController(
      vsync: this,
      duration: new Duration(
        milliseconds: 350,
      ),
    );
    _borderAnimationController.addStatusListener(
      (animationStatus) {
        switch (animationStatus) {
          case AnimationStatus.completed:
            _borderAnimationController.reverse();
            break;
          case AnimationStatus.dismissed:
            _borderAnimationController.forward();
            break;
          case AnimationStatus.forward:
            break;
          case AnimationStatus.reverse:
            break;
        }
      },
    );
    _borderAnimationController.forward();
  }

  @override
  void dispose() {
    _borderAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AnimatedBuilder(
            animation: _borderAnimationController,
            builder: (context, child) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.91,
                  // height: 130,
                  margin: EdgeInsets.fromLTRB(15, 10, 15, 20),
                  padding: EdgeInsets.all(15),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      left: BorderSide(
                          color: AppColors.primary
                              .withOpacity(_borderAnimationController.value),
                          width: 2),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        blurRadius: 12,
                        offset: Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.title,
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            widget.amount,
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 30,
                                fontWeight: FontWeight.w800),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            widget.currency,
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 20,
                                fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                      Divider(
                        color: AppColors.primary,
                        thickness: 2,
                        indent: 16,
                        endIndent: 16,
                      ),
                      Text(
                        widget.subTitle1,
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w800),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            widget.totalCommissionsToBePaid,
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 20,
                                fontWeight: FontWeight.w800),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            widget.currency,
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                      Divider(
                        color: AppColors.primary,
                        thickness: 2,
                        indent: 16,
                        endIndent: 16,
                      ),
                      Text(
                        widget.subTitle2,
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w800),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            widget.totalCommissionPaid,
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 20,
                                fontWeight: FontWeight.w800),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            widget.currency,
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
        Positioned(
          bottom: 230,
          right: 0,
          child: AvatarGlow(
            glowColor: AppColors.primary,
            endRadius: 20.0,
            duration: Duration(milliseconds: 500),
            repeat: true,
            showTwoGlows: true,
            curve: Curves.ease,
            repeatPauseDuration: Duration(milliseconds: 100),
            child: Container(),
          ),
        ),
      ],
    );
  }
}

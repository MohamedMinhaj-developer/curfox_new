import 'dart:async';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/infrastructure/models/data/orderReview.dart';
import 'package:curfox/infrastructure/services/orderService.dart';
import 'package:curfox/screens/orders/remarks/components/tag.dart';
import 'package:curfox/screens/widgets/customAppbar.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'components/remark.dart';

class OrderReviews extends StatefulWidget {
  const OrderReviews({Key? key, required this.orderID}) : super(key: key);
  final String orderID;

  @override
  _OrderReviewsState createState() => _OrderReviewsState();
}

class _OrderReviewsState extends State<OrderReviews> {
  //post section heights
  final double closedHeight = 65;
  final double openHeight = 295;

  dynamic progress;
  TextEditingController _remarkController = TextEditingController();
  ScrollController _scrollController = ScrollController();
  bool postContentVisibility = false;
  late double postSectionHeight;
  List<Color> postButtonColors = [AppColors.primary, AppColors.primary];
  List<String> selectedTags = [];

  @override
  void initState() {
    super.initState();
    postSectionHeight = closedHeight;
    OrderService.markRemarkAsRead(widget.orderID);
  }

  @override
  void dispose() {
    _remarkController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  restorePostButton() {
    setState(() {
      _remarkController.clear();
      postSectionHeight = closedHeight;
      postContentVisibility = false;
      postButtonColors = [AppColors.primary, AppColors.primary];
    });
  }

  launchPostSection() {
    setState(() {
      postSectionHeight = openHeight;
      postButtonColors = [Colors.white.withOpacity(0.85), Colors.white.withOpacity(0.4)];
    });
    scrollDown();
    Future.delayed(const Duration(milliseconds: 100), () {
      setState(() {
        postContentVisibility = true;
      });
    });
  }

  void setSelectedTags(List<String> selectedTags) {
    setState(() {
      this.selectedTags = selectedTags;
    });
  }

  void scrollDown() {
    try {
      Timer(Duration(milliseconds: 200), () => _scrollController.jumpTo(_scrollController.position.maxScrollExtent));
    } catch (e) {
      print(e);
    }
  }

  getRemarks() {
    return OrderService.getRemarks(widget.orderID);
  }

  List<Widget> buildRemarkTags() {
    List<Widget> widgets = [];
    widgets.add(Icon(FontAwesomeIcons.tags));
    for (dynamic key in Constants.orderRemarkTagMap.keys){
      widgets.add(SizedBox(width: 15));
      widgets.add(RemarkTag(text: key, color: Constants.orderRemarkTagMap[key]!['color']!, selectedTags: selectedTags, setSelectedTags: setSelectedTags));
    }
    return widgets;
  }

  Future<bool> _onBackPressed() async {
    if (postSectionHeight == openHeight) {
      restorePostButton();
    } else {
      Navigator.of(context).pop();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPressed,
      child: ProgressHUD(
        child: Builder(
          builder: (context) {
            progress = ProgressHUD.of(context);
            return Scaffold(
              appBar: customAppbar(context, title: "REMARKS", onBackPressed: () {
                Navigator.of(context).pop();
              }),
              body: Container(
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
                child: FutureBuilder<List<OrderRemark>>(
                  future: getRemarks(),
                  builder: (BuildContext context, AsyncSnapshot<List<OrderRemark>> postSnapshot) {
                    if (postSnapshot.data != null) {
                      return Column(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                if (postSectionHeight == openHeight) {
                                  restorePostButton();
                                }
                              },
                              child: postSnapshot.data!.length != 0
                                  ? Padding(
                                      padding: const EdgeInsets.fromLTRB(0, 7, 0, 9),
                                      child: ListView.builder(
                                        controller: _scrollController,
                                        itemCount: postSnapshot.data!.length,
                                        itemBuilder: (context, index) {
                                          return OrderReviewComponent(
                                            review: postSnapshot.data![index],
                                            restorePostButton: restorePostButton,
                                            heightPercentage: postSectionHeight,
                                            onTap: () {
                                              if (postSectionHeight == openHeight) {
                                                restorePostButton();
                                              }
                                            },
                                          );
                                        },
                                      ),
                                    )
                                  : Container(
                                      width: MediaQuery.of(context).orientation == Orientation.portrait ? MediaQuery.of(context).size.width * 0.7 : MediaQuery.of(context).size.width * 0.3,
                                      height: MediaQuery.of(context).orientation == Orientation.portrait ? MediaQuery.of(context).size.width * 0.7 : MediaQuery.of(context).size.width * 0.3,
                                      child: Lottie.asset(
                                        'assets/animations/remarkSearch.json',
                                      ),
                                    ),
                            ),
                          ),
                          AnimatedContainer(
                            decoration: BoxDecoration(
                              color: Colors.white12,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black87,
                                  spreadRadius: 2,
                                  blurRadius: 1,
                                  offset: Offset(0, 0),
                                ),
                              ],
                            ),
                            duration: new Duration(milliseconds: 200),
                            height: postSectionHeight,
                            width: MediaQuery.of(context).size.width,
                            child: InkWell(
                              onTap: () {
                                launchPostSection();
                              },
                              child: Card(
                                elevation: 5,
                                child: AnimatedContainer(
                                  duration: new Duration(milliseconds: 200),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(3),
                                    gradient: LinearGradient(
                                      colors: [
                                        postButtonColors[0],
                                        postButtonColors[1],
                                      ],
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                    ),
                                  ),
                                  child: Stack(
                                    children: [
                                      Center(
                                        child: AnimatedOpacity(
                                          opacity: !postContentVisibility ? 1.0 : 0.0,
                                          duration: Duration(milliseconds: 100),
                                          child: Text(
                                            "Add remark",
                                            style: TextStyle(
                                              fontSize: 22,
                                              color: Color(0xFFf0f0f0),
                                              fontWeight: FontWeight.w600,
                                              shadows: <Shadow>[
                                                Shadow(
                                                  offset: Offset(0, 0),
                                                  blurRadius: 15.0,
                                                  color: Colors.black38,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      IgnorePointer(
                                        ignoring: !postContentVisibility,
                                        child: AnimatedOpacity(
                                          opacity: postContentVisibility ? 1.0 : 0.0,
                                          duration: Duration(milliseconds: 100),
                                          child: Column(
                                            children: [
                                              Expanded(
                                                child: Container(
                                                  padding: const EdgeInsets.fromLTRB(15, 25, 15, 15),
                                                  child: ListView(
                                                    children: [
                                                      SingleChildScrollView(
                                                        scrollDirection: Axis.horizontal,
                                                        child: Row(
                                                          children: buildRemarkTags(),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height: 20,
                                                      ),
                                                      Container(
                                                        height: 125,
                                                        child: Center(
                                                          child: TextField(
                                                            controller: _remarkController,
                                                            expands: true,
                                                            minLines: null,
                                                            maxLines: null,
                                                            maxLength: 50,
                                                            keyboardType: TextInputType.multiline,
                                                            decoration: InputDecoration(
                                                              enabledBorder: OutlineInputBorder(
                                                                borderRadius: BorderRadius.circular(10),
                                                                borderSide: BorderSide(color: Colors.black.withOpacity(0.65), width: 2.0),
                                                              ),
                                                              focusedBorder: OutlineInputBorder(
                                                                borderRadius: BorderRadius.circular(10),
                                                                borderSide: BorderSide(color: Colors.black.withOpacity(0.65), width: 2.0),
                                                              ),
                                                              labelStyle: TextStyle(color: Colors.white70),
                                                              counterStyle: TextStyle(
                                                                color: Colors.black.withOpacity(0.65),
                                                              ),
                                                            ),
                                                            textAlign: TextAlign.start,
                                                            textAlignVertical: TextAlignVertical.top,
                                                            style: TextStyle(
                                                              color: Colors.black.withOpacity(0.75),
                                                              fontSize: 15,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      GestureDetector(
                                                        onTap: () async {
                                                          try {
                                                            if (_remarkController.text != "") {
                                                              progress.show();
                                                              String? message = await OrderService.addRemark(widget.orderID, _remarkController.text, selectedTags);
                                                              progress.dismiss();
                                                              if (message == "Success") {
                                                                selectedTags.clear();
                                                                FocusScope.of(context).unfocus();
                                                                restorePostButton();
                                                                scrollDown();
                                                                await showCoolAlert(context, true, "Remark added successfully");
                                                              } else {
                                                                await showCoolAlert(context, false, message!);
                                                              }
                                                            } else {
                                                              await showCoolAlert(context, false, "Please enter a message");
                                                            }
                                                          } catch (e) {
                                                            progress.dismiss();
                                                            await showCoolAlert(context, false, e.toString());
                                                          }
                                                        },
                                                        child: Padding(
                                                          padding: const EdgeInsets.fromLTRB(0, 15, 0, 0),
                                                          child: Container(
                                                            height: 50,
                                                            width: MediaQuery.of(context).size.width,
                                                            decoration: BoxDecoration(
                                                              color: AppColors.primary,
                                                              borderRadius: BorderRadius.all(Radius.circular(5)),
                                                              boxShadow: [
                                                                BoxShadow(
                                                                  color: Colors.black.withOpacity(0.3),
                                                                  blurRadius: 5,
                                                                  offset: Offset(0, 1),
                                                                ),
                                                              ],
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                "Add",
                                                                style: TextStyle(
                                                                  fontSize: 20,
                                                                  color: Color(0xFFf0f0f0),
                                                                  fontFamily: 'OpenSans',
                                                                  fontWeight: FontWeight.w600,
                                                                  shadows: <Shadow>[
                                                                    Shadow(
                                                                      offset: Offset(0, 0),
                                                                      blurRadius: 15.0,
                                                                      color: Colors.black38,
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    } else {
                      return LoadingIndicator();
                    }
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

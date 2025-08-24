import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/infrastructure/models/data/orderReview.dart';
import 'package:curfox/screens/orders/remarks/components/readByList.dart';
import 'package:curfox/screens/orders/remarks/components/tag.dart';
import 'package:flutter/material.dart';

class OrderReviewComponent extends StatelessWidget {
  const OrderReviewComponent({Key? key, required this.review, required this.restorePostButton, required this.heightPercentage, required this.onTap}) : super(key: key);
  final OrderRemark review;
  final double heightPercentage;
  final Function restorePostButton;
  final Function onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 7, 10, 0),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(6, 0, 6, 6),
            child: AnimatedContainer(
              duration: new Duration(milliseconds: 500),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(10)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 12,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(8, 15, 8, 8),
                        child: Row(
                          children: [
                            InkWell(
                              splashColor: Colors.transparent,
                              onTap: () => onTap,
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(3, 0, 10, 0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(100),
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.white10,
                                        spreadRadius: 3,
                                        blurRadius: 2,
                                        offset: Offset(0, 0),
                                      ),
                                    ],
                                  ),
                                  child: CircleAvatar(
                                    radius: 18,
                                    backgroundImage: AssetImage('assets/images/profile.png'),
                                  ),
                                ),
                              ),
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  (review.remarkedBy['first_name'] ?? '') + " " + (review.remarkedBy['last_name'] ?? ''),
                                  style: TextStyle(fontSize: 15, color: Colors.black87, fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(15, 3, 15, 3),
                        child: Container(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            review.remark,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black87,
                              // fontFamily: 'OpenSans',
                              // fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(15, 3, 15, 20),
                        child: Text(
                          DateTime.parse(review.createdAt).toLocal().toString().substring(0, 16),
                          style: TextStyle(fontSize: 14, color: Colors.black54),
                        ),
                      ),
                      review.tags.isNotEmpty
                          ? Padding(
                              padding: const EdgeInsets.fromLTRB(10, 0, 10, 20),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: review.tags
                                      .map((e) => Padding(
                                            padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
                                            child: RemarkTag(
                                              text: e,
                                              color: Constants.orderRemarkTagMap[e]!['color']!,
                                              selectedTags: [],
                                              setSelectedTags: null,
                                              displayTag: true,
                                            ),
                                          ))
                                      .toList(),
                                ),
                              ),
                            )
                          : Container(),
                    ],
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () async {
                        return showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return ReadByList(readByList: review.readBy);
                          },
                        );
                      },
                      child: Container(
                        height: 40,
                        width: 60,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(10),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              offset: Offset(0, 0),
                              blurRadius: 5,
                            ),
                          ],
                        ),
                        child: Center(
                            child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              review.readBy.length.toString(),
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(width: 5),
                            Icon(
                              Icons.remove_red_eye,
                              color: Colors.white,
                              size: 19,
                            ),
                          ],
                        )),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
